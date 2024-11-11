From: "NovaViper" <NovaViper@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wivrn: init at 0.19
Date: Mon, 11 Nov 2024 06:49:12 +0000
Message-ID: <316975.c2467367663@nixpkgs.nixlore.dev>
In-Reply-To: <316975@nixpkgs.nixlore.dev>
References: <316975@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316975#issuecomment-2467367663
X-GitHub-Login: NovaViper
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey thanks @PassiveLemon! Adding monado-vulkan-layers to the `hardware.graphics.extraPackages` made it actually stop segfaulting! ~I hadn't been able to get VRChat working, I can get it to go past the EAC issues but then it just immedately closes with `GLib-GObject-CRITICAL **: 00:44:54.893: g_object_unref: assertion 'G_IS_OBJECT (object)' failed` in the journal 😭~ 
Ah I found out I had to unset `SDL_VIDEODRIVER`, and that made EAC not scream anymore and VRChat now works and runs fine!


I'm also looking at setting up StardustXR, is there currently anyway to set it up in NixOS along with WiVRn?

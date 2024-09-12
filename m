From: "gbtb" <gbtb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nexusmods-app: 0.4.1 -> 0.6.1
Date: Thu, 12 Sep 2024 16:32:38 +0000
Message-ID: <331150.c2346758455@nixpkgs.nixlore.dev>
In-Reply-To: <331150@nixpkgs.nixlore.dev>
References: <331150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331150#issuecomment-2346758455
X-GitHub-Login: gbtb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here is the logic for creating desktop files - https://github.com/Nexus-Mods/NexusMods.App/blob/v0.6.0/src/NexusMods.CrossPlatform/ProtocolRegistration/ProtocolRegistrationLinux.cs . From the context looks like that it's meant to be used for mime handler registration.

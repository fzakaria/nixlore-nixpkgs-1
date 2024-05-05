From: "GangolfOvaert" <GangolfOvaert@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mopidy: pipewire connection fails
Date: Sun, 05 May 2024 16:15:50 +0000
Message-ID: <307061.c2094865212@nixpkgs.nixlore.dev>
In-Reply-To: <307061@nixpkgs.nixlore.dev>
References: <307061@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/307061#issuecomment-2094865212
X-GitHub-Login: GangolfOvaert
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note sure if its an NixOS issue here, because i have the same behavior on Arch aswell.

`Mai 05 18:07:36 laptop mopidy[4373]: [ALSOFT] (EE) Failed to connect PipeWire event context (errno: 112)
Mai 05 18:07:36 laptop mopidy[4373]: WARNING  2024-05-05 18:07:36,974 [4373:MainThread] mopidy.audio.gst
Mai 05 18:07:36 laptop mopidy[4373]:   GStreamer warning: Failed to connect: Connection refused
Mai 05 18:07:37 laptop mopidy[4373]: ERROR    2024-05-05 18:07:37,678 [4373:MainThread] mopidy.audio.gst
Mai 05 18:07:37 laptop mopidy[4373]:   GStreamer error: Could not get/set settings from/on resource.`

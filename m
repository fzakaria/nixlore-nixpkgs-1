From: "Morxemplum" <Morxemplum@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mcpelauncher-qt: Cant play multiplayer world and the audio is not working
Date: Mon, 27 Oct 2025 23:28:12 +0000
Message-ID: <380493.c3453756136@nixpkgs.nixlore.dev>
In-Reply-To: <380493@nixpkgs.nixlore.dev>
References: <380493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/380493#issuecomment-3453756136
X-GitHub-Login: Morxemplum
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh, did they finally fix the audio issues with the SDL3 media library? Well, if that is the case, perhaps we can undo some of my patches regarding switching to GLFW and the PulseAudio server.

Does the game run natively under Wayland through SDL3? The primary reason I switched to use GLFW is to not use XWayland and experience the bugs that come with it.

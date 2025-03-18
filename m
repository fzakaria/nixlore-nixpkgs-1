From: "acuteaangle" <acuteaangle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] aporia: init at 0-unstable-2024-06-01
Date: Tue, 18 Mar 2025 15:56:15 +0000
Message-ID: <316347.c2733795015@nixpkgs.nixlore.dev>
In-Reply-To: <316347@nixpkgs.nixlore.dev>
References: <316347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316347#issuecomment-2733795015
X-GitHub-Login: acuteaangle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> You can run it the following command, to avoid breaking your system 😅
Ah, thank you :) I haven’t messed around with the VM tests much.

`xauth:  file /home/alice/.Xauthority does not exist` seems to be the relevant line here—X11 needs that to exist (with valid contents) to start.

I’m writing from a phone currently won’t be able to access my main system for about an hour, but I’d start by grepping around the Nixpkgs tests for ‘X11’ or ‘Xauthority’ to see how it’s resolved elsewhere.

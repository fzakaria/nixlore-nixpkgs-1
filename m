From: "pineapplehunter" <pineapplehunter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mqttx-cli: init at 1.11.0
Date: Mon, 02 Sep 2024 00:44:02 +0000
Message-ID: <337730.c2323576926@nixpkgs.nixlore.dev>
In-Reply-To: <337730@nixpkgs.nixlore.dev>
References: <337730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337730#issuecomment-2323576926
X-GitHub-Login: pineapplehunter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looking at other repos such as AUR, they don't seem to have mqttx-cli in them.
I can think of three solutions to the conflicting binary name problem.

1. Let the user install only one package
2. Change the desktop app binary to `mqttx-desktop` or something similar
3. Change the cli app binary to `mqtttx-cli` or something similar

The first option does not seem good because I can see some users wanting both packages at the same time. The second option seems good IMO but is a breaking change for the users currently using MQTTX desktop app. The third option seems to be the easiest.

I'll change this cli app name to `mqttx-cli` for now.

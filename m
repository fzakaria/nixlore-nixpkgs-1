From: "binh2301" <binh2301@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Microsoft Edge Sidebar and copilot doesn't work
Date: Wed, 20 May 2026 17:13:02 +0000
Message-ID: <345125.c4500790634@nixpkgs.nixlore.dev>
In-Reply-To: <345125@nixpkgs.nixlore.dev>
References: <345125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/345125#issuecomment-4500790634
X-GitHub-Login: binh2301
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If copy `HubApps` file to `~/.config/microsoft-edge/Default` does not work, You can try to find the actual Profile path of Edge by `edge://version/`, then copy HubApps to that Profile path. It worked for me on the Fedora 44.

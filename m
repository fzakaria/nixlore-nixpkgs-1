From: "chenxiex" <chenxiex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Microsoft Edge Sidebar and copilot doesn't work
Date: Wed, 04 Feb 2026 05:39:27 +0000
Message-ID: <345125.c3845474173@nixpkgs.nixlore.dev>
In-Reply-To: <345125@nixpkgs.nixlore.dev>
References: <345125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/345125#issuecomment-3845474173
X-GitHub-Login: chenxiex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think all the hubapps file is the same ? (i attach HubApps file, just remove the .txt, github doesnt support uploading it)
> 
> [HubApps.txt](https://github.com/user-attachments/files/17536771/HubApps.txt)

Not entirely. One should edit `"current_locale": "value"` at the second line to the system/edge/copilot (Not sure, try them) locale, or it may not work.

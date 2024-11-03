From: "Bot-wxt1221" <Bot-wxt1221@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] allmark: fix build
Date: Sun, 03 Nov 2024 06:44:18 +0000
Message-ID: <352579.c2453317717@nixpkgs.nixlore.dev>
In-Reply-To: <352579@nixpkgs.nixlore.dev>
References: <352579@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352579#issuecomment-2453317717
X-GitHub-Login: Bot-wxt1221
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@zi3m5f Done. I'd love to just keep it like this. We need to replace go-cdb to cdb as well. I create patch by partly backporting from https://github.com/hmmftg/allmark. 

Anyway, patch from https://github.com/andreaskoch/allmark/pull/37/files should be too big. It remove vendor in this patch.

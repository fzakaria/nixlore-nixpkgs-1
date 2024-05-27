From: "cdmistman" <cdmistman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bun: add baseline release
Date: Mon, 27 May 2024 15:42:04 +0000
Message-ID: <313760.r2081178551@nixpkgs.nixlore.dev>
In-Reply-To: <313760@nixpkgs.nixlore.dev>
References: <313760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313760#pullrequestreview-2081178551
X-GitHub-Login: cdmistman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

no worries at all! these 2 changes and any other changes needed to get it working :)

ideally we select `src` before calling `buildBun`, and depending on system also add the result of a `buildBun <baseline source>`

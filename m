From: "GetPsyched" <GetPsyched@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] logseq: init at 0.10.9-unstable-2025-03-11
Date: Mon, 31 Mar 2025 11:56:48 +0000
Message-ID: <389363.c2766003416@nixpkgs.nixlore.dev>
In-Reply-To: <389363@nixpkgs.nixlore.dev>
References: <389363@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389363#issuecomment-2766003416
X-GitHub-Login: GetPsyched
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> When you build the logseq manually from their repo at 0.10.9, then run electron27 on `static/out/Logseq-x84_64/resources/app`, does that work? Because that shouldn't be influenced by nix. That way we could find out wether the culprit is this package or not...

Somehow it just works now. Maybe it was a unix permissions issue? I don't know what changed from then and now but it works and I'll stop complaining :)

---

Thanks a lot for packaging this back in (especially from source). I've tinkered around the app a fair bit and everything seems to work just fine.

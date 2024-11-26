From: "tomodachi94" <tomodachi94@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] maven.buildMaven: drop
Date: Tue, 26 Nov 2024 02:10:21 +0000
Message-ID: <358562.c2499476176@nixpkgs.nixlore.dev>
In-Reply-To: <358562@nixpkgs.nixlore.dev>
References: <358562@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358562#issuecomment-2499476176
X-GitHub-Login: tomodachi94
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Concerning the redirects, IIUC there's a place for parking deprecated attribute paths. Maintainers deprecate library functions and packages now and then, this should be similar, right?

Yes, that seems logical. @GetPsyched (author of PR adding the redirects stuff), do you know how we could do this?

> If not, it should be possible to create an anchor on the release note entry 

Definitely possible, we add anchors to list items all the time in the Nixpkgs manual:
```
- []{#somewhere-over-the-rainbow} Somewhere over the rainbow, way up high...
```

I'm not sure `redirects.json` supports redirecting from the Nixpkgs manual to the NixOS manual (where the release notes live).

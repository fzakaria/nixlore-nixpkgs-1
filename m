From: "Moraxyc" <Moraxyc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: atlassian-cli: unable to install package
Date: Sat, 27 Sep 2025 17:50:02 +0000
Message-ID: <419539.c3341945667@nixpkgs.nixlore.dev>
In-Reply-To: <419539@nixpkgs.nixlore.dev>
References: <419539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/419539#issuecomment-3341945667
X-GitHub-Login: Moraxyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This situation is quite confusing. From what I can tell, the old `atlassian-cli` is now maintained by [Appfire](https://apps.appf.re/acli) and has been renamed `Appfire Command Line Interface`, while [Atlassian](https://developer.atlassian.com/cloud/acli/guides/introduction/) themselves have released a different tool also called `acli (Atlassian Command Line Interface)`. I don’t fully understand all the history behind this renaming and overlap, but in order to address potential demand for `Atlassian’s acli`, I opened a [PR](https://github.com/NixOS/nixpkgs/pull/446714) to add it to nixpkgs (since on [Repology](https://repology.org/project/acli/versions) the `acli` package points to Atlassian’s version, I followed that pname as well).

I believe the current `atlassian-cli` package should be renamed and upgraded, but I’m not sure what the best pname would be in this case. What do you think?

Also, I should mention that I’m not very familiar with these tools. While I’m listed as the maintainer for `Atlassian’s acli` in the [PR](https://github.com/NixOS/nixpkgs/pull/446714), in practice all I can do is keep the package building and up to date — I can’t really guarantee its full functionality. If there are stakeholders or daily users of `Atlassian’s acli` who’d like to step in as maintainers, that would be fantastic!

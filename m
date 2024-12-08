From: "hsjobeki" <hsjobeki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] doc: include nixdoc for `lib.fetchers`
Date: Sun, 08 Dec 2024 13:34:13 +0000
Message-ID: <362453.c2525907253@nixpkgs.nixlore.dev>
In-Reply-To: <362453@nixpkgs.nixlore.dev>
References: <362453@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362453#issuecomment-2525907253
X-GitHub-Login: hsjobeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@GetPsyched.

I just found another bug.

Feeding this markdown file causes nrd to never terminate. (Since `#somehwhere` doesnt exist)

```md
# Heading{#1}

## heading [link](#somewhere) {#id}
```

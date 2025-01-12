From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] asymptote: fix build on Darwin
Date: Sun, 12 Jan 2025 18:24:53 +0000
Message-ID: <373252.c2585859685@nixpkgs.nixlore.dev>
In-Reply-To: <373252@nixpkgs.nixlore.dev>
References: <373252@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373252#issuecomment-2585859685
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There is already:
```
      # keep local src and patches even if duplicated in the top level asymptote
      # so that top level updates do not break texlive
```

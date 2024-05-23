From: "DanielSidhion" <DanielSidhion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] doc: migrate lib.filesystem to doc-comment format
Date: Thu, 23 May 2024 06:58:51 +0000
Message-ID: <312222.r2073002382@nixpkgs.nixlore.dev>
In-Reply-To: <312222@nixpkgs.nixlore.dev>
References: <312222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312222#pullrequestreview-2073002382
X-GitHub-Login: DanielSidhion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I did some more digging and figured out the CSS we need to make the nested definition list more readable. Made a suggestion to turn what you have into a proper definition list with the terms, which (along with the CSS change in #313891) will look good IMO:

![image](https://github.com/NixOS/nixpkgs/assets/160084/3a5c9a55-58f5-4ca8-9d26-e0afac211cf1)

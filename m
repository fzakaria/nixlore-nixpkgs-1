From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gnomeExtensions: update the download url
Date: Sun, 02 Jun 2024 15:54:22 +0000
Message-ID: <316693.c2143910410@nixpkgs.nixlore.dev>
In-Reply-To: <316693@nixpkgs.nixlore.dev>
References: <316693@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316693#issuecomment-2143910410
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I don't know if there is a guarantee that each version of the extension won't change.

IIRC, there’s not. Which is why we store the metadata in `extensions.json` and replace it in the FODs.

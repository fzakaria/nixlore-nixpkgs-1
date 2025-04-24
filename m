From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] appimageTools: passthru postExtract option to wrapType2
Date: Thu, 24 Apr 2025 07:12:48 +0000
Message-ID: <399356.c2826607298@nixpkgs.nixlore.dev>
In-Reply-To: <399356@nixpkgs.nixlore.dev>
References: <399356@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399356#issuecomment-2826607298
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Alright, in that case I don't get why you would use `extractType2` and `wrapType2` in the same derivation.
Unless I'm misunderstanding the builder, you get the extracted content in the working directory, and therefore don't need to reference the extracted content explicitly.

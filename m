From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] 24.11 rename codeName to Vicuna
Date: Sun, 09 Jun 2024 20:07:15 +0000
Message-ID: <318511.c2156766987@nixpkgs.nixlore.dev>
In-Reply-To: <318511@nixpkgs.nixlore.dev>
References: <318511@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318511#issuecomment-2156766987
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> We need to keep code name simple and universal, not every culture know how to type ñ on their keyboard

The animals don't carry any relevant meaning. Just refer to the releases by their date versioning.

> Avoid unnecessary and potential trouble caused by unicode

Fixing Unicode compatibility throughout the ecosystem is a worthy goal, and it is beneficial for the .NET ecosystem as well.

At this point, I don't believe we have a strong motivation to accept this change. We can revisit this topic, if and when we do. Until then, let's keep fixing these kinds of issues.

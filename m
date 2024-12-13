From: "timhae" <timhae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] technitium-dns-server-library: dns-server-v13.2 -> dns-server-v13.6.0
Date: Fri, 13 Dec 2024 12:41:07 +0000
Message-ID: <364119.c2541377885@nixpkgs.nixlore.dev>
In-Reply-To: <364119@nixpkgs.nixlore.dev>
References: <364119@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364119#issuecomment-2541377885
X-GitHub-Login: timhae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think the dns server itself would have been updated eventually, not sure if the update script logic is capable of tying those two together.. but yeah, maybe it doesn't make much sense to have separate PRs for the server and the library because one will break the other.. maybe we can put them back into one package and create a more elaborate update script that will update both the library and the server in the same package. But I wouldn't want to miss out on the automatic merge (if I were the maintainer).

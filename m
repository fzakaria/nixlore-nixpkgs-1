From: "bdesham" <bdesham@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nix-env upgrade fails on darwin
Date: Wed, 10 Jan 2024 16:07:53 +0000
Message-ID: <276413.c1885150281@nixpkgs.nixlore.dev>
In-Reply-To: <276413@nixpkgs.nixlore.dev>
References: <276413@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/276413#issuecomment-1885150281
X-GitHub-Login: bdesham
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can also confirm that this is fixed as of eabe8d3eface69f5bb16c18f8662a702f50c20d5, which is a descendant of 576c4f4af5094340f6bbd1a74a54a5e28b6e916d.

@ConnorBaker It doesn’t look like that commit added any tests. Would it be possible to add some so that no one inadvertently breaks this again in the future?

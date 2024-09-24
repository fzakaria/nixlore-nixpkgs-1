From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] knot-dns: add support for dnstap
Date: Tue, 24 Sep 2024 14:31:19 +0000
Message-ID: <344150.c2371472844@nixpkgs.nixlore.dev>
In-Reply-To: <344150@nixpkgs.nixlore.dev>
References: <344150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344150#issuecomment-2371472844
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't think dnstap is relevant to any kind of backups.  The consumer of data flowing through dnstap might do something, like collect information into some database, but the producer doesn't care.

From: "oddlama" <oddlama@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] stalwart-mail: 0.10.7 -> 0.11.1; stalwart-mail.webadmin: 0.1.20 -> 0.1.21
Date: Tue, 07 Jan 2025 13:25:39 +0000
Message-ID: <371532.c2575293023@nixpkgs.nixlore.dev>
In-Reply-To: <371532@nixpkgs.nixlore.dev>
References: <371532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371532#issuecomment-2575293023
X-GitHub-Login: oddlama
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes this will break the module, we have to move those keys. Also there might be a typo in their updating.md, I'm not sure why the new option should be called `spam-filter.webadmin`. From what I can see in their code, it should be `resource.webadmin` which makes more sense.

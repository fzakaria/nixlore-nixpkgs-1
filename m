From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] curl: apply eventfd free patch
Date: Thu, 16 Jan 2025 08:43:09 +0000
Message-ID: <373692.c2594882219@nixpkgs.nixlore.dev>
In-Reply-To: <373692@nixpkgs.nixlore.dev>
References: <373692@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373692#issuecomment-2594882219
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I see no point for rebuilding darwin stdenvs for what seems to be a linux-specific fix.  Included in staging-next now https://github.com/NixOS/nixpkgs/pull/371501

From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] cvs: adopt and modernize
Date: Thu, 10 Oct 2024 19:36:25 +0000
Message-ID: <347762.c2405892488@nixpkgs.nixlore.dev>
In-Reply-To: <347762@nixpkgs.nixlore.dev>
References: <347762@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347762#issuecomment-2405892488
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't think it matters so much.

The current method for customization has some annoying pitfalls; e.g. optional parameters can possibly clash with existing or future packages - https://github.com/NixOS/nixpkgs/pull/342692/files#r1785284171

Besides, I am waiting Atemu's experiments at https://github.com/NixOS/nixpkgs/pull/312432 before trying anything too savage in terms of customization.
For now the defaults established here are good enough.

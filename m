From: "ibizaman" <ibizaman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] Add function to generate a config file with out of band values
Date: Mon, 02 Mar 2026 20:07:04 +0000
Message-ID: <328472.c3986639347@nixpkgs.nixlore.dev>
In-Reply-To: <328472@nixpkgs.nixlore.dev>
References: <328472@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328472#issuecomment-3986639347
X-GitHub-Login: ibizaman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ambroisie step 1: create some regression tests https://github.com/NixOS/nixpkgs/pull/495933 :) Instead of creating a brand new function like in this PR, I will instead modify `genJqSecretsReplacement` to call a new `genSecretsReplacement` function which works with any generator function and thus not just for JSON.

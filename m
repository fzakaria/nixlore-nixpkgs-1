From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildComposerProject/Repository: drop empty phases
Date: Tue, 23 Apr 2024 09:38:04 +0000
Message-ID: <306226.c2071859288@nixpkgs.nixlore.dev>
In-Reply-To: <306226@nixpkgs.nixlore.dev>
References: <306226@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306226#issuecomment-2071859288
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I may be wrong, but these phases were left there for the `finalAttrs` pattern. Maybe @jtojnar will be able to confirm this.

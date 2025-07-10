From: "lf-" <lf-@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc: Add necessary details to understand dep propagation
Date: Thu, 10 Jul 2025 08:04:50 +0000
Message-ID: <423954.c3056207205@nixpkgs.nixlore.dev>
In-Reply-To: <423954@nixpkgs.nixlore.dev>
References: <423954@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423954#issuecomment-3056207205
X-GitHub-Login: lf-
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No, since they are the same offsets so it will just make the table less usable and more confusing. The purpose of this table is to explain the offsets and how they relate to each type of dependency (and adding a tiny reminder of why one might use each dependency type is helpful to remembering why one is looking at the table or the motivations of cross in general). 

I do wonder if it would be useful to write a very terse sentence for each of the Gentzen trees in the section that leads people to understand what the notation means without having to read Wikipedia (which is notoriously confusing on math or computing related subjects).

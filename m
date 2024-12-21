From: "xanderio" <xanderio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] elixir_1_18: init at 1.18.0
Date: Sat, 21 Dec 2024 13:36:59 +0000
Message-ID: <366645.c2558124850@nixpkgs.nixlore.dev>
In-Reply-To: <366645@nixpkgs.nixlore.dev>
References: <366645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366645#issuecomment-2558124850
X-GitHub-Login: xanderio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I agree with keeping the latest on both. I do want to point to the tradeoff that packages relying on elixir or erlang might break. When we catch breakage , it should be just a matter of notifying the maintainers and letting them do what is appropriate for their package (pinning version of elixir or patching their package) Thank you for making this PR and starting this discussion !

This bump of the default elixir/erlang version shouldn't then be backported to the release branches.

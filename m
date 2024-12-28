From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] ghostty: add nixos tests, add build options, fix x11 backend
Date: Sat, 28 Dec 2024 07:00:31 +0000
Message-ID: <368726.c2564237113@nixpkgs.nixlore.dev>
In-Reply-To: <368726@nixpkgs.nixlore.dev>
References: <368726@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368726#issuecomment-2564237113
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> 👋 for ghostty package, I'm getting a build error both on master and this PR, by any chance @getchoo have you run into it while making changes here?

Can't say I have :(

An error about libappstream is actually *very* confusing as I'm not sure what could be using it. As this is already happening on master though, I would encourage a separate issue to investigate further

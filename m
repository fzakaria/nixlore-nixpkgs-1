From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] cudaPackages: introduce and use cudaLib
Date: Wed, 14 May 2025 14:49:06 +0000
Message-ID: <406531.c2880534509@nixpkgs.nixlore.dev>
In-Reply-To: <406531@nixpkgs.nixlore.dev>
References: <406531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406531#issuecomment-2880534509
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> As for the library, are the leading underscores and added comments not enough? I'm okay with making more of it private (in the same way as before, with underscores and comments) -- I really just want to be able to re-use it immediately.

My hunch is there's an issue with making the "library" (static stuff) part of the fixpoint used for overrides&extensions, I feel those should be separate. But ok let's ignore this for a second.

Say we make it `cudaLib` at the top-level. Do we make the "database" a member of that?

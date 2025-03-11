From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] amber-lang: generate bash completion; fix build on darwin
Date: Tue, 11 Mar 2025 14:48:15 +0000
Message-ID: <388412.c2714616337@nixpkgs.nixlore.dev>
In-Reply-To: <388412@nixpkgs.nixlore.dev>
References: <388412@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388412#issuecomment-2714616337
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'd go straightly merge this as it's already failing on hydra. The patch is merged upstream, but not main branch. I don't know how they handle `staging` branch, so just in case they do force push there, I'll choose not to remove my patch file.

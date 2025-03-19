From: "msanft" <msanft@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] ociTools: rework OCI image building
Date: Wed, 19 Mar 2025 08:09:36 +0000
Message-ID: <390624.c2735667536@nixpkgs.nixlore.dev>
In-Reply-To: <390624@nixpkgs.nixlore.dev>
References: <390624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390624#issuecomment-2735667536
X-GitHub-Login: msanft
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@fricklerhandwerk - as you worked on the docs for some time iirc:

> NOTE: If your Manual build passes locally and you see this message in CI, you probably need a rebase.

The build indeed works locally, but I can't quite understand this notice. I'd understand it if there'd be sections that the remote state doesn't see, but that should not be the case here. Onto what should one rebase here to have the manual build succeed in CI?

From: "iamanaws" <iamanaws@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mongodb-atlas-cli: merge previous init pr
Date: Thu, 27 Feb 2025 21:10:55 +0000
Message-ID: <385465.c2689119857@nixpkgs.nixlore.dev>
In-Reply-To: <385465@nixpkgs.nixlore.dev>
References: <385465@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385465#issuecomment-2689119857
X-GitHub-Login: iamanaws
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Apart from mongodb-atlas-cli, I would like to add mongodb-atlas
> > Would it be allowed to also add an alternative package like this?
> 
> I'm not aware of any rules against it, but I'm also not sure what value it has over just installing `mongodb-atlas-cli` and `mongosh` individually.

There isn't a significant technical advantage, but bundling them can simplify the installation process. MongoDB's own repositories follow this approach, as shown in their [Atlas CLI installation docs](https://www.mongodb.com/docs/atlas/cli/current/install-atlas-cli/).

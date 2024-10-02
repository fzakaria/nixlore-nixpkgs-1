From: "mhdask" <mhdask@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/doc/immich: init
Date: Wed, 02 Oct 2024 09:35:09 +0000
Message-ID: <344300.c2388054863@nixpkgs.nixlore.dev>
In-Reply-To: <344300@nixpkgs.nixlore.dev>
References: <344300@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344300#issuecomment-2388054863
X-GitHub-Login: mhdask
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Could you update to 1.116.2 beforehand and then migrate to the module?

@Atemu I just tried this, I upgraded the docker version first, and then made a fresh dump from that, but still have the same issue.

> @mhdask I'm sorry to report that I also had this issue. I ended up just deleting the database and redoing _everything_.
> 
> I worked for hours to try and fix it, but unfortunately never got anywhere.

While I dont know how many photos you have, I would really prefer not having to do this, as I have around 35k photos, 5k vidoes, which have been index, thumbnailed, machine learned, etc.. 😆 


> This is odd. TypeORM seems to check if the table exists before actually trying to create it. https://github.com/typeorm/typeorm/blob/e7649d2746f907ff36b1efb600402dedd5f5a499/src/migration/MigrationExecutor.ts#L496
> 
> Could this be an issue with the search path?

@Scrumplex Is this something i can check?

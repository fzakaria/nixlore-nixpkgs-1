From: "nat-418" <nat-418@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] knock: init at 0.0.2
Date: Fri, 08 Mar 2024 08:55:32 +0000
Message-ID: <294140.c1985300936@nixpkgs.nixlore.dev>
In-Reply-To: <294140@nixpkgs.nixlore.dev>
References: <294140@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294140#issuecomment-1985300936
X-GitHub-Login: nat-418
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


> Often can `ldflags` help to get smaller binaries.
> 
> ```shell
>   ldflags = [
>     "-w"
>     "-s"
>   ];
> ```

Interesting. Could you explain a bit more here? What are the tradeoffs of disabling the symbol table and DWARF generation?

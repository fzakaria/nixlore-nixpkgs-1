From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bicep: 0.26.54 -> 0.27.1
Date: Thu, 23 May 2024 22:03:09 +0000
Message-ID: <314082.c2128092687@nixpkgs.nixlore.dev>
In-Reply-To: <314082@nixpkgs.nixlore.dev>
References: <314082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314082#issuecomment-2128092687
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Update script is broken:
> 
>     * https://r.ryantm.com/log/bicep/2024-05-18.log

Yeah... looks like the fetch-deps didn't actually update the file. Creating a PR for it. https://github.com/NixOS/nixpkgs/pull/314112

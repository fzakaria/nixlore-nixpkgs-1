From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] netdata: 1.44.3 -> 1.45.3
Date: Sun, 24 Mar 2024 16:02:53 +0000
Message-ID: <298641.c2016853975@nixpkgs.nixlore.dev>
In-Reply-To: <298641@nixpkgs.nixlore.dev>
References: <298641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298641#issuecomment-2016853975
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Duplicate `protobuf`:
> 
> ```
>   buildInputs = [ bash curl jemalloc json_c libuv zlib libyaml protobuf ]
> ...
>      ++ lib.optionals (withCloud || withConnPrometheus) [ protobuf ]
> ```

Fixed.

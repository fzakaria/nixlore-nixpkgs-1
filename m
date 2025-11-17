From: "s0me1newithhand7s" <s0me1newithhand7s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zapret: add *bin files
Date: Mon, 17 Nov 2025 18:15:15 +0000
Message-ID: <405024.c3543268054@nixpkgs.nixlore.dev>
In-Reply-To: <405024@nixpkgs.nixlore.dev>
References: <405024@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405024#issuecomment-3543268054
X-GitHub-Login: s0me1newithhand7s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Any updates on this? While using `blockcheck` from this package, I got messages that
> fake files were needed for additional functionality:
> 
> ```
> - curl_test_http3 ipv4 search.nixos.org : nfqws --dpi-desync=fake --dpi-desync-fake-quic=/nix/store/fh4daffa3sjpb5cm8fb46jgxcql25c0y-zapret-72.2/usr/share/zapret/files/fake/quic_initial_www_google_com.bin --dpi-desync-repeats=5
> could not read /nix/store/fh4daffa3sjpb5cm8fb46jgxcql25c0y-zapret-72.2/usr/share/zapret/files/fake/quic_initial_www_google_com.bin
> curl: (28) Connection timed out after 2002 milliseconds
> ```

i think `curl (28)` have nothing to do with binaries... 

about updates - i can't say for sure since on my side `zapret` just not an applicable solution and i can't test it's fuctionality

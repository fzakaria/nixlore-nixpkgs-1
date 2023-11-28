From: "atopuzov" <atopuzov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] add writable option to services.ttyd
Date: Tue, 28 Nov 2023 13:52:48 +0000
Message-ID: <268504.c1829890471@nixpkgs.nixlore.dev>
In-Reply-To: <268504@nixpkgs.nixlore.dev>
References: <268504@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268504#issuecomment-1829890471
X-GitHub-Login: atopuzov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think this should default to true as we run `${pkgs.shadow}/bin/login` to basically allow shell over web. Or just better set to true without an additional parameter. 
I ran into this when testing out 23.11 so we should back port this change.

For reference default behavior was changed in ttyd in https://github.com/tsl0922/ttyd/commit/f8efcddb0b615de7086fdb3c5f452d1ee42f32a3

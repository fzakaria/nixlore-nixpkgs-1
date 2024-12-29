From: "perstarkse" <perstarkse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: looking-glass-client
Date: Sun, 29 Dec 2024 13:20:54 +0000
Message-ID: <368827.c2564724061@nixpkgs.nixlore.dev>
In-Reply-To: <368827@nixpkgs.nixlore.dev>
References: <368827@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/368827#issuecomment-2564724061
X-GitHub-Login: perstarkse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Specifying to use gcc13 in nativeBuildInputs works. Looking into it it seems that there is a somewhat stale PR in the nanosvg repo that silences the warning causing the error https://github.com/memononen/nanosvg/pull/256 . This is not my domain and Im unsure on how to best approach this situation.

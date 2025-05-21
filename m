From: "isabelroses" <isabelroses@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] srm-cuarzo,louvre: disown
Date: Wed, 21 May 2025 14:45:05 +0000
Message-ID: <405406.r2858026803@nixpkgs.nixlore.dev>
In-Reply-To: <405406@nixpkgs.nixlore.dev>
References: <405406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405406#pullrequestreview-2858026803
X-GitHub-Login: isabelroses
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

looking at other packages, you should just make the list empty rather then delete the key.
e.g. `maintainers  = [ ];`

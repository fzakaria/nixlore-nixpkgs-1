From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] blisp: silence implicit-function-declaration on Darwin
Date: Fri, 17 Nov 2023 13:58:59 +0000
Message-ID: <268069.c1816480172@nixpkgs.nixlore.dev>
In-Reply-To: <268069@nixpkgs.nixlore.dev>
References: <268069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268069#issuecomment-1816480172
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Would you please add `meta.platforms` to the package? Currently, ofborg detects no rebuilds on darwin.

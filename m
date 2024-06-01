From: "johanot" <johanot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/services.kubernetes.kubelet: handle non-lower case chars in hostname
Date: Sat, 01 Jun 2024 19:22:59 +0000
Message-ID: <315144.c2143556438@nixpkgs.nixlore.dev>
In-Reply-To: <315144@nixpkgs.nixlore.dev>
References: <315144@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315144#issuecomment-2143556438
X-GitHub-Login: johanot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I approve of this. I just wonder if it could potentially break anything for others that rely on the old behavior. Maybe a rel note is in order?

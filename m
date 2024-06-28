From: "srhb" <srhb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/kubernetes: forces etcd to wait for etcd.pem and adds tests
Date: Fri, 28 Jun 2024 06:21:07 +0000
Message-ID: <321339.c2196223118@nixpkgs.nixlore.dev>
In-Reply-To: <321339@nixpkgs.nixlore.dev>
References: <321339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321339#issuecomment-2196223118
X-GitHub-Login: srhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think this looks good to me too. Is it also safe on apiserver nodes where the etcd service is not colocated?

From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] github: add k3s label
Date: Tue, 07 May 2024 22:27:56 +0000
Message-ID: <309867.c2099416880@nixpkgs.nixlore.dev>
In-Reply-To: <309867@nixpkgs.nixlore.dev>
References: <309867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309867#issuecomment-2099416880
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Unfortunately K3s and (NixOS) Kubernetes are different distributions with different cycles, issues, etc. There isn't overlap. So a Kubernetes label for K3s maintainers would be useless.

the label is to filter issues and PRs right ? a "k3s" label would be aimed just at a few maintainers while a "kubernetes" one would be of interest to more maintainers and users (I dont think it would add too much noise ?). The nixpkgs project stretches the limits of label support in github, selecting a label in UI is slow for me for instance which is why I dont propose to add both "kubernetes" and "k3s". 

I dont have any particular authority over labels, just sharing my sentiment. I get how convenient a label is to maintainers,I myself added the "jupyter" label.

From: "l4b4r4b4b4" <l4b4r4b4b4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: k3s: failed to prepare subPath
Date: Tue, 17 Jun 2025 20:55:09 +0000
Message-ID: <408044.c2981806719@nixpkgs.nixlore.dev>
In-Reply-To: <408044@nixpkgs.nixlore.dev>
References: <408044@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/408044#issuecomment-2981806719
X-GitHub-Login: l4b4r4b4b4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@johanot interesting, might have had to inject the util-linux.withPatches to kubelet as well. I only added rke-server and agent and thought it would inherit... 

Will just run with my approach until the patch makes it through the staging processes and the revisit.

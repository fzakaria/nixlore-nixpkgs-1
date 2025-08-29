From: "bornav" <bornav@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: k3s: GPU Passthrough for Nvidia / AMD / Intel
Date: Fri, 29 Aug 2025 10:34:05 +0000
Message-ID: <288037.c3236569456@nixpkgs.nixlore.dev>
In-Reply-To: <288037@nixpkgs.nixlore.dev>
References: <288037@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/288037#issuecomment-3236569456
X-GitHub-Login: bornav
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Xnyle 
> apiVersion: v1
    kind: Pod
    spec:
      containers:
      - resources:
          requests:
            nvidia.com/gpu-all: "1"

i personaly run stuff in the runtimeclass nvidia, and specify the env for discovery,
 not sure if your way allows you to have multiple pods use the same gpu namespace without using gpu splitting, which is not ideal IMO

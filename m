From: "Redhawk18" <Redhawk18@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ollama 0.3.1 option for cuda no longer seems to be invoking the GPU
Date: Mon, 26 Aug 2024 17:27:51 +0000
Message-ID: <333123.c2310706898@nixpkgs.nixlore.dev>
In-Reply-To: <333123@nixpkgs.nixlore.dev>
References: <333123@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/333123#issuecomment-2310706898
X-GitHub-Login: Redhawk18
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I actually fixed it by changing 
`environmentVariables.HSA_OVERRIDE_GFX_VERSION = "10.3.0";`
 to
`environmentVariables.HSA_OVERRIDE_GFX_VERSION = "10.1.0";`

I'm not sure why it works, but it does :laughing:

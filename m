From: "tscolari" <tscolari@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: Vanta Agent
Date: Fri, 06 Jun 2025 12:47:00 +0000
Message-ID: <327619.c2949162718@nixpkgs.nixlore.dev>
In-Reply-To: <327619@nixpkgs.nixlore.dev>
References: <327619@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/327619#issuecomment-2949162718
X-GitHub-Login: tscolari
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@nazarewk, this is the format of `/etc/vanta.conf`:
```
{                                                                                                                                                                                                                                                                                                                                                                                  
        "ACTIVATION_REQUESTED_NONCE": 000000000000,
        "AGENT_KEY":"0000000000000000000",
        "OWNER_EMAIL":"0000000@000000.000",
        "REGION":"us",
        "NEEDS_OWNER":true
}
```
I believe it gets populated intiially by `vanta-cli config update` when the original installation script runs with the provided keys

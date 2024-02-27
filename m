From: "AndrewKvalheim" <AndrewKvalheim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: AWS CLI v2: urllib3 Dependency Version Issue
Date: Tue, 27 Feb 2024 22:30:36 +0000
Message-ID: <288382.c1967772031@nixpkgs.nixlore.dev>
In-Reply-To: <288382@nixpkgs.nixlore.dev>
References: <288382@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/288382#issuecomment-1967772031
X-GitHub-Login: AndrewKvalheim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just hit this due to #108516 and had success with this workaround:

```console
$ env --unset PYTHONPATH aws --version
aws-cli/2.13.33 Python/3.11.6 Linux/6.1.79 source/x86_64.nixos.23 prompt/off
```

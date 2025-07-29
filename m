From: "kKdH" <kKdH@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: picoscope: fails to open Fatal Unhandled Exception
Date: Tue, 29 Jul 2025 12:31:20 +0000
Message-ID: <423343.c3132288533@nixpkgs.nixlore.dev>
In-Reply-To: <423343@nixpkgs.nixlore.dev>
References: <423343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/423343#issuecomment-3132288533
X-GitHub-Login: kKdH
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is this issue related to the one in the PicoScope forum [here](https://www.picotech.com/support/viewtopic.php?p=152108&sid=57e3d4bd167d772e20cd70b4272688c9#p152108)?

The proposed workaround to execute:

```shell
cd /opt/picoscope/lib
sudo execstack -c /opt/picoscope/lib/*.so*
```

Solved the problem for me on Ubuntu.

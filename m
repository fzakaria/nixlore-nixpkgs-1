From: "Masrkai" <Masrkai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: metasploit-framework: msfdb init fails with 'cannot load such file -- rspec/core'
Date: Sun, 31 Aug 2025 07:13:39 +0000
Message-ID: <388825.c3239844394@nixpkgs.nixlore.dev>
In-Reply-To: <388825@nixpkgs.nixlore.dev>
References: <388825@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/388825#issuecomment-3239844394
X-GitHub-Login: Masrkai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

MSF is unusable in NixOS, rendering also some other apps like armitage unusable too
```
$ msfdb init
Source locally installed gems is ignoring #<Bundler::StubSpecification name=rbs version=3.4.0 platform=ruby> because it is missing extensions
Source locally installed gems is ignoring #<Bundler::StubSpecification name=racc version=1.7.3 platform=ruby> because it is missing extensions
Source locally installed gems is ignoring #<Bundler::StubSpecification name=debug version=1.9.2 platform=ruby> because it is missing extensions
Source locally installed gems is ignoring #<Bundler::StubSpecification name=rbs version=3.4.0 platform=ruby> because it is missing extensions
Source locally installed gems is ignoring #<Bundler::StubSpecification name=racc version=1.7.3 platform=ruby> because it is missing extensions
Source locally installed gems is ignoring #<Bundler::StubSpecification name=debug version=1.9.2 platform=ruby> because it is missing extensions
Running the 'init' command for the database:
Existing database found, attempting to start it
Starting database at /home/masrkai/.msf4/db...waiting for server to start.... stopped waiting
pg_ctl: could not start server
Examine the log output.

```

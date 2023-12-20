From: "chreekat" <chreekat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: New sshd-config check doesn't support null `listenAddresses.port`
Date: Wed, 20 Dec 2023 12:12:15 +0000
Message-ID: <275629@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/275629
X-GitHub-Login: chreekat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

I just tried upgrading to 23.11, and my ssh config no longer works. I specify `services.openssh.listenAddresses = [ { addr = "blah"; } ];`

and during a rebuild I get:
```
Invalid port '' in test mode specification lport=
error: builder for '/nix/store/7m2qm3xacf8g0sax8i1q1dmjzr97769n-check-sshd-config.drv' failed with exit code 1
```
### Notify maintainers

@Ma27 , @CRTified seem to have been in here last.

I have a PR incoming as soon as git finishes pushing my branch to GitHub.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/275629

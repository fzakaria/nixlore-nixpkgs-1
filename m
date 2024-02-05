From: "TeamLinux01" <TeamLinux01@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Package request: Secure Socket Funneling
Date: Mon, 05 Feb 2024 17:50:27 +0000
Message-ID: <286539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/286539
X-GitHub-Login: TeamLinux01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Project description**

Secure Socket Funneling (SSF) is a network tool and toolkit.

It provides simple and efficient ways to forward data from multiple sockets (TCP or UDP) through a single secure TLS tunnel to a remote computer.

SSF is cross platform (Windows, Linux, OSX) and comes as standalone executables.

Features:

    Local and remote TCP port forwarding
    Local and remote UDP port forwarding
    Local and remote SOCKS server
    Local and remote shell through sockets
    File copy
    Native relay protocol
    TLS connection with the strongest cipher-suites


**Metadata**

* homepage URL: https://securesocketfunneling.github.io/ssf/
* source URL: https://github.com/securesocketfunneling/ssf
* license: Copyright (c) 2017 SSF

This software is using:
  * Boost project released with Boost Software License 1.0
  * OpenSSL project released with OpenSSL License and SSLeay License
  * Google Test project released with BSD 3-Clause license
  * CMake modules project released with Boost Software License 1.0
  * HTTP Parser project released with MIT license
  * cxxopts project released with MIT license
  * spdlog project released with MIT license
  * msgpack-c project released with Boost Software License 1.0

Permission is hereby granted, free of charge, to any person obtaining a copy
of this software and associated documentation files (the "Software"), to deal
in the Software without restriction, including without limitation the rights
to use, copy, modify, merge, publish, distribute, sublicense, and/or sell
copies of the Software, and to permit persons to whom the Software is
furnished to do so, subject to the following conditions:

The above copyright notice and this permission notice shall be included in
all copies or substantial portions of the Software.

THE SOFTWARE IS PROVIDED "AS IS", WITHOUT WARRANTY OF ANY KIND, EXPRESS OR
IMPLIED, INCLUDING BUT NOT LIMITED TO THE WARRANTIES OF MERCHANTABILITY,
FITNESS FOR A PARTICULAR PURPOSE AND NONINFRINGEMENT. IN NO EVENT SHALL THE
AUTHORS OR COPYRIGHT HOLDERS BE LIABLE FOR ANY CLAIM, DAMAGES OR OTHER
LIABILITY, WHETHER IN AN ACTION OF CONTRACT, TORT OR OTHERWISE, ARISING FROM,
OUT OF OR IN CONNECTION WITH THE SOFTWARE OR THE USE OR OTHER DEALINGS IN
THE SOFTWARE.
* platforms: linux

---
GitHub: https://github.com/NixOS/nixpkgs/issues/286539

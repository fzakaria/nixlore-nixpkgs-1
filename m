From: "axelkar" <axelkar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Update_request:_frida-python_16.0.19_=E2=86=92_16.2.5?=
Date: Fri, 27 Sep 2024 13:43:40 +0000
Message-ID: <316092.c2379320276@nixpkgs.nixlore.dev>
In-Reply-To: <316092@nixpkgs.nixlore.dev>
References: <316092@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/316092#issuecomment-2379320276
X-GitHub-Login: axelkar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Frida 16.2.2 moved the _frida module to frida._frida, and frida-tools 12.4.1 uses frida._frida. As a result, frida-tools on unstable is broken. Why did #336422 get approved without testing?

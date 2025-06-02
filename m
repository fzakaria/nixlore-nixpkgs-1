From: "onny" <onny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] opensnitch: 1.6.9 -> 1.7.0.0
Date: Mon, 02 Jun 2025 12:41:24 +0000
Message-ID: <412616.c2930499606@nixpkgs.nixlore.dev>
In-Reply-To: <412616@nixpkgs.nixlore.dev>
References: <412616@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412616#issuecomment-2930499606
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Test fails for me:
```
vm-test-run-opensnitch> client_allowed_ebpf # curl: (28) Failed to connect to server port 80 after 132854 ms: Could not connect to server
vm-test-run-opensnitch> client_allowed_ebpf: output:
vm-test-run-opensnitch> !!! Traceback (most recent call last):
vm-test-run-opensnitch> !!!   File "<string>", line 8, in <module>
vm-test-run-opensnitch> !!!     client_allowed_ebpf.succeed("curl http://server")
vm-test-run-opensnitch> !!! 
vm-test-run-opensnitch> !!! RequestedAssertionFailed: command `curl http://server` failed (exit code 28)
```

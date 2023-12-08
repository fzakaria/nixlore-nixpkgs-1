From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] protobuf_25: init at 25.1
Date: Fri, 08 Dec 2023 00:39:39 +0000
Message-ID: <272493.c1846322589@nixpkgs.nixlore.dev>
In-Reply-To: <272493@nixpkgs.nixlore.dev>
References: <272493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272493#issuecomment-1846322589
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unfortuantely, the `protobuf_25.passthru.tests.pythonProtobuf` test fails. But seems to just be related to the test suit having issues with local imports

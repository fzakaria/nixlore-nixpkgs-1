From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kitty: Re-enable some tests
Date: Fri, 04 Oct 2024 12:47:38 +0000
Message-ID: <338070.c2393631076@nixpkgs.nixlore.dev>
In-Reply-To: <338070@nixpkgs.nixlore.dev>
References: <338070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338070#issuecomment-2393631076
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The tests now pass for darwin x86 as:

```
test_transfer_receive (kitty_tests.file_transmission.TestFileTransmission.test_transfer_receive) ... ok
test_transfer_send (kitty_tests.file_transmission.TestFileTransmission.test_transfer_send) ... ok
```

This is because of the patch included. I don't think we should merge it here though (it was merged in upstream: https://github.com/kovidgoyal/kitty/pull/7939) I will drop the patch and disable the test cases for now, but we should be able to re-enable them with the next kitty release.

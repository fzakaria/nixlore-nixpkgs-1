From: "linsui" <linsui@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Resizing Rio window crashes GNOME
Date: Fri, 01 Dec 2023 07:14:06 +0000
Message-ID: <271214.c1835584252@nixpkgs.nixlore.dev>
In-Reply-To: <271214@nixpkgs.nixlore.dev>
References: <271214@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/271214#issuecomment-1835584252
X-GitHub-Login: linsui
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


```
12月 01 15:07:15 PC gnome-shell[2707]: #0       233db608 i   resource:///org/gnome/shell/ui/init.js:21 (262c1cb70ba0 @ 48)
12月 01 15:07:15 PC gnome-shell[2707]: == Stack trace for context 0x233139e0 ==
12月 01 15:07:15 PC gnome-shell[2707]: gnome-shell: ../nouveau/pushbuf.c:730: nouveau_pushbuf_data: Assertion `kref' failed.
12月 01 15:07:15 PC gnome-shell[2707]: nouveau:         0x80000585
12月 01 15:07:15 PC gnome-shell[2707]: nouveau:         0x00000012
12月 01 15:07:15 PC gnome-shell[2707]: nouveau:         0x00000000
12月 01 15:07:15 PC gnome-shell[2707]: nouveau:         0x200205f7
12月 01 15:07:15 PC gnome-shell[2707]: nouveau:         0x80040586
12月 01 15:07:15 PC gnome-shell[2707]: nouveau:         0x8000050b
12月 01 15:07:15 PC gnome-shell[2707]: nouveau:         0x3f000000
12月 01 15:07:15 PC gnome-shell[2707]: nouveau:         0x3f000000
12月 01 15:07:15 PC gnome-shell[2707]: nouveau:         0x000001a0
12月 01 15:07:15 PC gnome-shell[2707]: nouveau:         0xa00308e3
12月 01 15:07:15 PC gnome-shell[2707]: nouveau:         0x00380000
12月 01 15:07:15 PC gnome-shell[2707]: nouveau:         0x00000000
12月 01 15:07:15 PC gnome-shell[2707]: nouveau:         0x00010000
12月 01 15:07:15 PC gnome-shell[2707]: nouveau:         0x200308e0
12月 01 15:07:15 PC gnome-shell[2707]: nouveau:         0x01e73c7f
12月 01 15:07:15 PC gnome-shell[2707]: nouveau:         0x00000000
12月 01 15:07:15 PC gnome-shell[2707]: nouveau:         0x200207c4
12月 01 15:07:15 PC gnome-shell[2707]: nouveau:         0x01e70010
12月 01 15:07:15 PC gnome-shell[2707]: nouveau:         0x00000000
12月 01 15:07:15 PC gnome-shell[2707]: nouveau:         0x00001020
12月 01 15:07:15 PC gnome-shell[2707]: nouveau:         0x20030708
12月 01 15:07:15 PC gnome-shell[2707]: nouveau:         0x01e73c7f
12月 01 15:07:15 PC gnome-shell[2707]: nouveau:         0x00000000
12月 01 15:07:15 PC gnome-shell[2707]: nouveau:         0x200207c2
12月 01 15:07:15 PC gnome-shell[2707]: nouveau:         0x01e7000c
12月 01 15:07:15 PC gnome-shell[2707]: nouveau:         0x00000000
12月 01 15:07:15 PC gnome-shell[2707]: nouveau:         0x00001020
12月 01 15:07:15 PC gnome-shell[2707]: nouveau:         0x20030704
12月 01 15:07:15 PC gnome-shell[2707]: nouveau:         0x01e73c7f
12月 01 15:07:15 PC gnome-shell[2707]: nouveau:         0x00000000
12月 01 15:07:15 PC gnome-shell[2707]: nouveau:         0x200207c0
12月 01 15:07:15 PC gnome-shell[2707]: nouveau:         0x01e70000
12月 01 15:07:15 PC gnome-shell[2707]: nouveau:         0x00000000
12月 01 15:07:15 PC gnome-shell[2707]: nouveau:         0x00001020
12月 01 15:07:15 PC gnome-shell[2707]: nouveau:         0x20030700
12月 01 15:07:15 PC gnome-shell[2707]: nouveau:         0x002000a9
12月 01 15:07:15 PC gnome-shell[2707]: nouveau:         0x00000020
12月 01 15:07:15 PC gnome-shell[2707]: nouveau:         0x200208e3
12月 01 15:07:15 PC gnome-shell[2707]: nouveau:         0x00380000
12月 01 15:07:15 PC gnome-shell[2707]: nouveau:         0x00000000
12月 01 15:07:15 PC gnome-shell[2707]: nouveau:         0x00010000
12月 01 15:07:15 PC gnome-shell[2707]: nouveau:         0x200308e0
12月 01 15:07:15 PC gnome-shell[2707]: nouveau:         0x800101d5
12月 01 15:07:15 PC gnome-shell[2707]: nouveau:         0x02100016
12月 01 15:07:15 PC gnome-shell[2707]: nouveau:         0x02620000
12月 01 15:07:15 PC gnome-shell[2707]: nouveau:         0x20020381
12月 01 15:07:15 PC gnome-shell[2707]: nouveau:         0x00000000
12月 01 15:07:15 PC gnome-shell[2707]: nouveau:         0x2001054f
12月 01 15:07:15 PC gnome-shell[2707]: nouveau:         0x00001111
12月 01 15:07:15 PC gnome-shell[2707]: nouveau:         0x20010680
12月 01 15:07:15 PC gnome-shell[2707]: nouveau:         0x800103e4
12月 01 15:07:15 PC gnome-shell[2707]: nouveau:         0x80000e04
12月 01 15:07:15 PC gnome-shell[2707]: nouveau:         0x800004b9
12月 01 15:07:15 PC gnome-shell[2707]: nouveau:         0x80000671
12月 01 15:07:15 PC gnome-shell[2707]: nouveau:         0x80000574
12月 01 15:07:15 PC gnome-shell[2707]: nouveau:         0x0fac6881
12月 01 15:07:15 PC gnome-shell[2707]: nouveau:         0x20010487
12月 01 15:07:15 PC gnome-shell[2707]: nouveau:         0x00000000
12月 01 15:07:15 PC gnome-shell[2707]: nouveau:         0x200105e7
12月 01 15:07:15 PC gnome-shell[2707]: nouveau:         0x00010001
12月 01 15:07:15 PC gnome-shell[2707]: nouveau:         0x00000438
12月 01 15:07:15 PC gnome-shell[2707]: nouveau:         0x00000780
12月 01 15:07:15 PC gnome-shell[2707]: nouveau:         0x2003048a
12月 01 15:07:15 PC gnome-shell[2707]: nouveau:         0x00000001
12月 01 15:07:15 PC gnome-shell[2707]: nouveau:         0x2001054e
12月 01 15:07:15 PC gnome-shell[2707]: nouveau:         0x00000000
12月 01 15:07:15 PC gnome-shell[2707]: nouveau:         0x00000040
12月 01 15:07:15 PC gnome-shell[2707]: nouveau:         0x00000016
12月 01 15:07:15 PC gnome-shell[2707]: nouveau:         0x01580000
12月 01 15:07:15 PC gnome-shell[2707]: nouveau:         0x00000000
12月 01 15:07:15 PC gnome-shell[2707]: nouveau:         0x200503f8
12月 01 15:07:15 PC gnome-shell[2707]: nouveau:         0x00000000
12月 01 15:07:15 PC gnome-shell[2707]: nouveau:         0x00000000
12月 01 15:07:15 PC gnome-shell[2707]: nouveau:         0x00000001
12月 01 15:07:15 PC gnome-shell[2707]: nouveau:         0x00000040
12月 01 15:07:15 PC gnome-shell[2707]: nouveau:         0x000000e6
12月 01 15:07:15 PC gnome-shell[2707]: nouveau:         0x00000438
12月 01 15:07:15 PC gnome-shell[2707]: nouveau:         0x00000780
12月 01 15:07:15 PC gnome-shell[2707]: nouveau:         0x00d00000
12月 01 15:07:15 PC gnome-shell[2707]: nouveau:         0x00000000
12月 01 15:07:15 PC gnome-shell[2707]: nouveau:         0x20090200
12月 01 15:07:15 PC gnome-shell[2707]: nouveau:         0x04380000
12月 01 15:07:15 PC gnome-shell[2707]: nouveau:         0x07800000
12月 01 15:07:15 PC gnome-shell[2707]: nouveau:         0x200203fd
12月 01 15:07:15 PC gnome-shell[2707]: nouveau:         0x00000000
12月 01 15:07:15 PC gnome-shell[2707]: nouveau:         0x02efd17f
12月 01 15:07:15 PC gnome-shell[2707]: nouveau:         0x00000000
12月 01 15:07:15 PC gnome-shell[2707]: nouveau:         0x02efd000
12月 01 15:07:15 PC gnome-shell[2707]: nouveau:         0x00000000
12月 01 15:07:15 PC gnome-shell[2707]: nouveau:         0x200505f2
12月 01 15:07:15 PC gnome-shell[2707]: nouveau:         0x00000186
12月 01 15:07:15 PC gnome-shell[2707]: nouveau:         0x200180c0
12月 01 15:07:15 PC gnome-shell[2707]: nouveau:         0x00000780
12月 01 15:07:15 PC gnome-shell[2707]: nouveau:         0x20018106
12月 01 15:07:15 PC gnome-shell[2707]: nouveau:         0x01e70000
12月 01 15:07:15 PC gnome-shell[2707]: nouveau:         0x00000000
12月 01 15:07:15 PC gnome-shell[2707]: nouveau:         0x027e4800
12月 01 15:07:15 PC gnome-shell[2707]: nouveau:         0x00000000
12月 01 15:07:15 PC gnome-shell[2707]: nouveau:         0x20048100
12月 01 15:07:15 PC gnome-shell[2707]: nouveau:         0x00000686
12月 01 15:07:15 PC gnome-shell[2707]: nouveau:         0x200180c0
12月 01 15:07:15 PC gnome-shell[2707]: nouveau:         0x00000023
12月 01 15:07:15 PC gnome-shell[2707]: nouveau:         0x0000025a
12月 01 15:07:15 PC gnome-shell[2707]: nouveau:         0x00000980
12月 01 15:07:15 PC gnome-shell[2707]: nouveau:         0x00000968
12月 01 15:07:15 PC gnome-shell[2707]: nouveau:         0x0a880000
12月 01 15:07:15 PC gnome-shell[2707]: nouveau:         0x00000000
12月 01 15:07:15 PC gnome-shell[2707]: nouveau:         0x0261f000
12月 01 15:07:15 PC gnome-shell[2707]: nouveau:         0x00000000
12月 01 15:07:15 PC gnome-shell[2707]: nouveau:         0x20088100
12月 01 15:07:15 PC gnome-shell[2707]: nouveau:         0x00000000
12月 01 15:07:15 PC gnome-shell[2707]: nouveau:         0x00000000
12月 01 15:07:15 PC gnome-shell[2707]: nouveau:         0x00000001
12月 01 15:07:15 PC gnome-shell[2707]: nouveau:         0x00000023
12月 01 15:07:15 PC gnome-shell[2707]: nouveau:         0x0000025a
12月 01 15:07:15 PC gnome-shell[2707]: nouveau:         0x00001030
12月 01 15:07:15 PC gnome-shell[2707]: nouveau:         0x200681c3
12月 01 15:07:15 PC gnome-shell[2707]: nouveau:         0x03303210
12月 01 15:07:15 PC gnome-shell[2707]: nouveau:         0x200181c2
12月 01 15:07:15 PC gnome-shell[2707]: nouveau:         0x00000686
12月 01 15:07:15 PC gnome-shell[2707]: nouveau:         0x200180c0
12月 01 15:07:15 PC gnome-shell[2707]: nouveau:         0x000001e6
12月 01 15:07:15 PC gnome-shell[2707]: nouveau:         0x0000000a
12月 01 15:07:15 PC gnome-shell[2707]: nouveau:         0x00000040
12月 01 15:07:15 PC gnome-shell[2707]: nouveau:         0x00000028
12月 01 15:07:15 PC gnome-shell[2707]: nouveau:         0x025eb000
12月 01 15:07:15 PC gnome-shell[2707]: nouveau:         0x00000000
12月 01 15:07:15 PC gnome-shell[2707]: nouveau:         0x0261a000
12月 01 15:07:15 PC gnome-shell[2707]: nouveau:         0x00000000
12月 01 15:07:15 PC gnome-shell[2707]: nouveau:         0x20088100
12月 01 15:07:15 PC gnome-shell[2707]: nouveau:         0x00000000
12月 01 15:07:15 PC gnome-shell[2707]: nouveau:         0x00000000
12月 01 15:07:15 PC gnome-shell[2707]: nouveau:         0x00000001
12月 01 15:07:15 PC gnome-shell[2707]: nouveau:         0x000001e6
12月 01 15:07:15 PC gnome-shell[2707]: nouveau:         0x0000000a
12月 01 15:07:15 PC gnome-shell[2707]: nouveau:         0x00001040
12月 01 15:07:15 PC gnome-shell[2707]: nouveau:         0x200681c3
12月 01 15:07:15 PC gnome-shell[2707]: nouveau:         0x03303210
12月 01 15:07:15 PC gnome-shell[2707]: nouveau:         0x200181c2
12月 01 15:07:15 PC gnome-shell[2707]: nouveau:         0x00000686
12月 01 15:07:15 PC gnome-shell[2707]: nouveau:         0x200180c0
12月 01 15:07:15 PC gnome-shell[2707]: nouveau:         0x0000000a
12月 01 15:07:15 PC gnome-shell[2707]: nouveau:         0x0000026c
12月 01 15:07:15 PC gnome-shell[2707]: nouveau:         0x000009c0
12月 01 15:07:15 PC gnome-shell[2707]: nouveau:         0x000009b0
12月 01 15:07:15 PC gnome-shell[2707]: nouveau:         0x02e80000
12月 01 15:07:15 PC gnome-shell[2707]: nouveau:         0x00000000
12月 01 15:07:15 PC gnome-shell[2707]: nouveau:         0x02870000
12月 01 15:07:15 PC gnome-shell[2707]: nouveau:         0x00000000
12月 01 15:07:15 PC gnome-shell[2707]: nouveau:         0x20088100
12月 01 15:07:15 PC gnome-shell[2707]: nouveau:         0x00000000
12月 01 15:07:15 PC gnome-shell[2707]: nouveau:         0x00000000
12月 01 15:07:15 PC gnome-shell[2707]: nouveau:         0x00000001
12月 01 15:07:15 PC gnome-shell[2707]: nouveau:         0x0000000a
12月 01 15:07:15 PC gnome-shell[2707]: nouveau:         0x0000026c
12月 01 15:07:15 PC gnome-shell[2707]: nouveau:         0x00001010
12月 01 15:07:15 PC gnome-shell[2707]: nouveau:         0x200681c3
12月 01 15:07:15 PC gnome-shell[2707]: nouveau:         0x03303210
12月 01 15:07:15 PC gnome-shell[2707]: nouveau:         0x200181c2
12月 01 15:07:15 PC gnome-shell[2707]: nouveau:         0x00000686
12月 01 15:07:15 PC gnome-shell[2707]: nouveau:         0x200180c0
12月 01 15:07:15 PC gnome-shell[2707]: nouveau:         0x000001e6
12月 01 15:07:15 PC gnome-shell[2707]: nouveau:         0x0000000a
12月 01 15:07:15 PC gnome-shell[2707]: nouveau:         0x00000040
12月 01 15:07:15 PC gnome-shell[2707]: nouveau:         0x00000028
12月 01 15:07:15 PC gnome-shell[2707]: nouveau:         0x025c3000
12月 01 15:07:15 PC gnome-shell[2707]: nouveau:         0x00000000
12月 01 15:07:15 PC gnome-shell[2707]: nouveau:         0x02615000
12月 01 15:07:15 PC gnome-shell[2707]: nouveau:         0x00000000
12月 01 15:07:15 PC gnome-shell[2707]: nouveau:         0x20088100
12月 01 15:07:15 PC gnome-shell[2707]: nouveau:         0x00000000
12月 01 15:07:15 PC gnome-shell[2707]: nouveau:         0x00000000
12月 01 15:07:15 PC gnome-shell[2707]: nouveau:         0x00000001
12月 01 15:07:15 PC gnome-shell[2707]: nouveau:         0x000001e6
12月 01 15:07:15 PC gnome-shell[2707]: nouveau:         0x0000000a
12月 01 15:07:15 PC gnome-shell[2707]: nouveau:         0x00001040
12月 01 15:07:15 PC gnome-shell[2707]: nouveau:         0x200681c3
12月 01 15:07:15 PC gnome-shell[2707]: nouveau:         0x03303210
12月 01 15:07:15 PC gnome-shell[2707]: nouveau:         0x200181c2
12月 01 15:07:15 PC gnome-shell[2707]: nouveau:         0x00000686
12月 01 15:07:15 PC gnome-shell[2707]: nouveau:         0x200180c0
12月 01 15:07:15 PC gnome-shell[2707]: nouveau:         0x0000000a
12月 01 15:07:15 PC gnome-shell[2707]: nouveau:         0x0000026c
12月 01 15:07:15 PC gnome-shell[2707]: nouveau:         0x000009c0
12月 01 15:07:15 PC gnome-shell[2707]: nouveau:         0x000009b0
12月 01 15:07:15 PC gnome-shell[2707]: nouveau:         0x0a850000
12月 01 15:07:15 PC gnome-shell[2707]: nouveau:         0x00000000
12月 01 15:07:15 PC gnome-shell[2707]: nouveau:         0x025f8000
12月 01 15:07:15 PC gnome-shell[2707]: nouveau:         0x00000000
12月 01 15:07:15 PC gnome-shell[2707]: nouveau:         0x20088100
12月 01 15:07:15 PC gnome-shell[2707]: nouveau:         0x00000000
12月 01 15:07:15 PC gnome-shell[2707]: nouveau:         0x00000000
12月 01 15:07:15 PC gnome-shell[2707]: nouveau:         0x00000001
12月 01 15:07:15 PC gnome-shell[2707]: nouveau:         0x0000000a
12月 01 15:07:15 PC gnome-shell[2707]: nouveau:         0x0000026c
12月 01 15:07:15 PC gnome-shell[2707]: nouveau:         0x00001010
12月 01 15:07:15 PC gnome-shell[2707]: nouveau:         0x200681c3
12月 01 15:07:15 PC gnome-shell[2707]: nouveau:         0x03303210
12月 01 15:07:15 PC gnome-shell[2707]: nouveau:         0x200181c2
12月 01 15:07:15 PC gnome-shell[2707]: nouveau:         0x00000686
12月 01 15:07:15 PC gnome-shell[2707]: nouveau:         0x200180c0
12月 01 15:07:15 PC gnome-shell[2707]: nouveau:         0x000001e6
12月 01 15:07:15 PC gnome-shell[2707]: nouveau:         0x0000000a
12月 01 15:07:15 PC gnome-shell[2707]: nouveau:         0x00000040
12月 01 15:07:15 PC gnome-shell[2707]: nouveau:         0x00000028
12月 01 15:07:15 PC gnome-shell[2707]: nouveau:         0x025eb000
12月 01 15:07:15 PC gnome-shell[2707]: nouveau:         0x00000000
12月 01 15:07:15 PC gnome-shell[2707]: nouveau:         0x025f3000
12月 01 15:07:15 PC gnome-shell[2707]: nouveau:         0x00000000
12月 01 15:07:15 PC gnome-shell[2707]: nouveau:         0x20088100
12月 01 15:07:15 PC gnome-shell[2707]: nouveau:         0x00000000
12月 01 15:07:15 PC gnome-shell[2707]: nouveau:         0x00000000
12月 01 15:07:15 PC gnome-shell[2707]: nouveau:         0x00000001
12月 01 15:07:15 PC gnome-shell[2707]: nouveau:         0x000001e6
12月 01 15:07:15 PC gnome-shell[2707]: nouveau:         0x0000000a
12月 01 15:07:15 PC gnome-shell[2707]: nouveau:         0x00001040
12月 01 15:07:15 PC gnome-shell[2707]: nouveau:         0x200681c3
12月 01 15:07:15 PC gnome-shell[2707]: nouveau:         0x03303210
12月 01 15:07:15 PC gnome-shell[2707]: nouveau:         0x200181c2
12月 01 15:07:15 PC gnome-shell[2707]: nouveau:         0x00000686
12月 01 15:07:15 PC gnome-shell[2707]: nouveau:         0x200180c0
12月 01 15:07:15 PC gnome-shell[2707]: nouveau:         0x000001e6
12月 01 15:07:15 PC gnome-shell[2707]: nouveau:         0x0000000a
12月 01 15:07:15 PC gnome-shell[2707]: nouveau:         0x00000040
12月 01 15:07:15 PC gnome-shell[2707]: nouveau:         0x00000028
12月 01 15:07:15 PC gnome-shell[2707]: nouveau:         0x025c3000
12月 01 15:07:15 PC gnome-shell[2707]: nouveau:         0x00000000
12月 01 15:07:15 PC gnome-shell[2707]: nouveau:         0x02ac5000
12月 01 15:07:15 PC gnome-shell[2707]: nouveau:         0x00000000
12月 01 15:07:15 PC gnome-shell[2707]: nouveau:         0x20088100
12月 01 15:07:15 PC gnome-shell[2707]: nouveau:         0x00000000
12月 01 15:07:15 PC gnome-shell[2707]: nouveau:         0x00000000
12月 01 15:07:15 PC gnome-shell[2707]: nouveau:         0x00000001
12月 01 15:07:15 PC gnome-shell[2707]: nouveau:         0x000001e6
12月 01 15:07:15 PC gnome-shell[2707]: nouveau:         0x0000000a
12月 01 15:07:15 PC gnome-shell[2707]: nouveau:         0x00001040
12月 01 15:07:15 PC gnome-shell[2707]: nouveau:         0x200681c3
12月 01 15:07:15 PC gnome-shell[2707]: nouveau:         0x03303210
12月 01 15:07:15 PC gnome-shell[2707]: nouveau:         0x200181c2
12月 01 15:07:15 PC gnome-shell[2707]: nouveau: ch5: psh 00000000 0000002078 0000002434
12月 01 15:07:15 PC gnome-shell[2707]: nouveau: ch5: buf 00000017 000000bc 00000002 00000002 00000000 (nil) 0x6440000 0xbe0000
12月 01 15:07:15 PC gnome-shell[2707]: nouveau: ch5: buf 00000016 00000017 00000002 00000000 00000002 (nil) 0x1580000 0x880000
12月 01 15:07:15 PC gnome-shell[2707]: nouveau: ch5: buf 00000015 00000016 00000002 00000000 00000002 (nil) 0xd00000 0x880000
12月 01 15:07:15 PC gnome-shell[2707]: nouveau: ch5: buf 00000014 00000007 00000002 00000002 00000000 (nil) 0x260000 0x80000
12月 01 15:07:15 PC gnome-shell[2707]: nouveau: ch5: buf 00000013 00000058 00000002 00000002 00000000 (nil) 0x2efd000 0x2000
12月 01 15:07:15 PC gnome-shell[2707]: nouveau: ch5: buf 00000012 0000000a 00000002 00000002 00000002 (nil) 0x7e0000 0x100000
12月 01 15:07:15 PC gnome-shell[2707]: nouveau: ch5: buf 00000011 0000000b 00000002 00000002 00000000 (nil) 0x8e0000 0x20000
12月 01 15:07:15 PC gnome-shell[2707]: nouveau: ch5: buf 00000010 00000008 00000002 00000002 00000000 (nil) 0x2e0000 0xe0000
12月 01 15:07:15 PC gnome-shell[2707]: nouveau: ch5: buf 0000000f 000000bd 00000002 00000002 00000002 (nil) 0x1e60000 0x20000
12月 01 15:07:15 PC gnome-shell[2707]: nouveau: ch5: buf 0000000e 0000005c 00000004 00000004 00000000 0x6d3ef402b000 0x27e4000 0x4000
12月 01 15:07:15 PC gnome-shell[2707]: nouveau: ch5: buf 0000000d 000000f5 00000004 00000004 00000000 0x6d3f1c633000 0x261f000 0x15000
12月 01 15:07:15 PC gnome-shell[2707]: nouveau: ch5: buf 0000000c 000000e5 00000002 00000000 00000002 (nil) 0xa880000 0x40000
12月 01 15:07:15 PC gnome-shell[2707]: nouveau: ch5: buf 0000000b 00000102 00000004 00000004 00000000 0x6d3f1c648000 0x261a000 0x5000
12月 01 15:07:15 PC gnome-shell[2707]: nouveau: ch5: buf 0000000a 000000b3 00000004 00000004 00000000 0x6d3f1c64d000 0x2870000 0x7000
12月 01 15:07:15 PC gnome-shell[2707]: nouveau: ch5: buf 00000009 000000ea 00000002 00000000 00000002 (nil) 0x2e80000 0xa000
12月 01 15:07:15 PC gnome-shell[2707]: nouveau: ch5: buf 00000008 00000101 00000004 00000004 00000000 0x6d3f1c654000 0x2615000 0x5000
12月 01 15:07:15 PC gnome-shell[2707]: nouveau: ch5: buf 00000007 00000100 00000004 00000004 00000000 0x6d3f1c78e000 0x25f8000 0x7000
12月 01 15:07:15 PC gnome-shell[2707]: nouveau: ch5: buf 00000006 000000f7 00000002 00000000 00000002 (nil) 0xa850000 0xa000
12月 01 15:07:15 PC gnome-shell[2707]: nouveau: ch5: buf 00000005 000000ff 00000004 00000004 00000000 0x6d3f1c7a8000 0x25f3000 0x5000
12月 01 15:07:15 PC gnome-shell[2707]: nouveau: ch5: buf 00000004 000000fe 00000002 00000000 00000002 (nil) 0x25eb000 0x8000
12月 01 15:07:15 PC gnome-shell[2707]: nouveau: ch5: buf 00000003 000000eb 00000004 00000004 00000000 0x6d3f1c7ad000 0x2ac5000 0x5000
12月 01 15:07:15 PC gnome-shell[2707]: nouveau: ch5: buf 00000002 000000e6 00000002 00000000 00000002 (nil) 0x25c3000 0x8000
12月 01 15:07:15 PC gnome-shell[2707]: nouveau: ch5: buf 00000001 00000006 00000004 00000000 00000004 0x6d3f1fdf1000 0x218000 0x1000
12月 01 15:07:15 PC gnome-shell[2707]: nouveau: ch5: buf 00000000 00000010 00000004 00000004 00000000 0x6d3f1c058000 0xb00000 0x80000
12月 01 15:07:15 PC gnome-shell[2707]: nouveau: ch5: krec 0 pushes 1 bufs 24 relocs 0
12月 01 15:07:15 PC gnome-shell[2707]: nouveau: kernel rejected pushbuf: No such device
12月 01 15:07:15 PC kernel: nouveau 0000:01:00.0: fifo:000000:0005:0005:[.gnome-shell-wr[2707]] errored - disabling channel
12月 01 15:07:15 PC kernel: nouveau 0000:01:00.0: gr: TRAP ch 5 [007f9e3000 .gnome-shell-wr[2707]]
12月 01 15:07:15 PC kernel: nouveau 0000:01:00.0: fifo:000000:0005:[.gnome-shell-wr[2707]] rc scheduled
12月 01 15:07:15 PC kernel: nouveau 0000:01:00.0: fifo: fault 00 [READ] at 000000000734e000 engine 00 [GR] client 01 [GPC0/T1_0] reason 02 [PTE] on channel 5 [007f9e3000 .gnome-shell-wr[2707]]
12月 01 15:00:28 PC .gnome-shell-wr[2707]: JS ERROR: Gio.DBusError: GDBus.Error:org.freedesktop.DBus.Error.UnknownProperty: Unknown interface org.freedesktop.IBus or property Engines.
12月 01 15:00:24 PC .gnome-shell-wr[2707]: Failed to launch ibus-daemon: 执行子进程“ibus-daemon”失败（No such file or directory）
12月 01 15:00:24 PC .gnome-shell-wr[2707]: Could not issue 'GetUnit' systemd call
12月 01 15:00:24 PC .gnome-shell-wr[2707]: Registering session with GDM
12月 01 15:00:24 PC .gnome-shell-wr[2707]: GNOME Shell started at Fri Dec 01 2023 15:00:19 GMT+0800 (中国标准时间)
12月 01 15:00:20 PC .gnome-shell-wr[2707]: GDBus.Error:org.freedesktop.DBus.Error.ServiceUnknown: The name org.freedesktop.GeoClue2 was not provided by any .service files
12月 01 15:00:19 PC .gnome-shell-wr[2707]: Error looking up permission: GDBus.Error:org.freedesktop.portal.Error.NotFound: No entry for geolocation
12月 01 15:00:19 PC .gnome-shell-wr[2707]: Failed to launch ibus-daemon: 执行子进程“ibus-daemon”失败（No such file or directory）
12月 01 15:00:19 PC .gnome-shell-wr[2707]: Could not issue 'GetUnit' systemd call
12月 01 15:00:19 PC .gnome-shell-wr[2707]: Unable to connect to ibus: 给定的地址为空
12月 01 15:00:19 PC .gnome-shell-wr[2707]: Will monitor session 2
12月 01 15:00:19 PC .gnome-shell-wr[2707]: Unset XDG_SESSION_ID, getCurrentSessionProxy() called outside a user session. Asking logind directly.
12月 01 15:00:18 PC .gnome-shell-wr[2707]: Using Wayland display name 'wayland-0'
12月 01 15:00:18 PC .gnome-shell-wr[2707]: Using public X11 display :0, (using :1 for managed services)
12月 01 15:00:18 PC .gnome-shell-wr[2707]: Boot VGA GPU /dev/dri/card0 selected as primary
12月 01 15:00:18 PC .gnome-shell-wr[2707]: Created gbm renderer for '/dev/dri/card1'
12月 01 15:00:18 PC .gnome-shell-wr[2707]: Created gbm renderer for '/dev/dri/card0'
12月 01 15:00:18 PC .gnome-shell-wr[2707]: Added device '/dev/dri/card1' (i915) using atomic mode setting.
12月 01 15:00:18 PC .gnome-shell-wr[2707]: Device '/dev/dri/card1' prefers shadow buffer
12月 01 15:00:18 PC .gnome-shell-wr[2707]: Added device '/dev/dri/card0' (nouveau) using non-atomic mode setting.
12月 01 15:00:18 PC .gnome-shell-wr[2707]: Device '/dev/dri/card0' prefers shadow buffer
12月 01 15:00:18 PC .gnome-shell-wr[2707]: Made thread 'KMS thread' realtime scheduled
12月 01 15:00:18 PC .gnome-shell-wr[2707]: Running GNOME Shell (using mutter 45.1) as a Wayland display server
```
This is the systemd log.

From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/3]_paho-mqtt-c:_1.3.13_->_1.3.14,_paho-mqtt-cpp:_1?= =?utf-8?q?.4.1_=E2=86=92_1.5.1?=
Date: Sat, 08 Feb 2025 08:05:10 +0000
Message-ID: <371999.c2644713420@nixpkgs.nixlore.dev>
In-Reply-To: <371999@nixpkgs.nixlore.dev>
References: <371999@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371999#issuecomment-2644713420
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On darwin:
```
paho.mqtt.cpp> /nix/store/lbw3ap2pn7nasxsv8xv8cfvl8np68097-libcxx-19.1.7-dev/include/c++/v1/string:820:42: error: implicit instantiation of undefined template 'std::char_traits<unsigned char>'
paho.mqtt.cpp>   820 |   static_assert(is_same<_CharT, typename traits_type::char_type>::value,
paho.mqtt.cpp>       |                                          ^
```

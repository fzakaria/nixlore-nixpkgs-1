From: "6t8k" <6t8k@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] exiv2: 0.28.0 -> 0.28.1
Date: Wed, 08 Nov 2023 22:24:03 +0000
Message-ID: <266341.c1802775731@nixpkgs.nixlore.dev>
In-Reply-To: <266341@nixpkgs.nixlore.dev>
References: <266341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266341#issuecomment-1802775731
X-GitHub-Login: 6t8k
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Build does not yet succeed. On `x86_64-linux`:

`$ nix build .#exiv2 -L --debug`:
```
<snip>
building of '/nix/store/m1f6hpxnx8nlqxahyd8ig52lcf1v1l5j-exiv2-0.28.1.drv^man,out' from .drv file: got EOF
building of '/nix/store/m1f6hpxnx8nlqxahyd8ig52lcf1v1l5j-exiv2-0.28.1.drv^man,out' from .drv file: woken up
building of '/nix/store/m1f6hpxnx8nlqxahyd8ig52lcf1v1l5j-exiv2-0.28.1.drv^man,out' from .drv file: build done
killing process 20957
builder process for '/nix/store/m1f6hpxnx8nlqxahyd8ig52lcf1v1l5j-exiv2-0.28.1.drv' finished
killing all processes running under uid '30001'
scanning for references for output 'dev' in temp location '/nix/store/m1f6hpxnx8nlqxahyd8ig52lcf1v1l5j-exiv2-0.28.1.drv.chroot/nix/store/1z03dgk82md5zvgaid4m2438682spmgw-exiv2-0.28.1-dev'
found reference to 'md7my7c0ikc2c4n3sz5lcm7j398c7a9v' at offset '18'
found reference to 'rvr5igdbzrnzmyjk0s2vl7skj1smk2il' at offset '104'
found reference to '1z03dgk82md5zvgaid4m2438682spmgw' at offset '180'
found reference to 'pac274s4q2znz5mha3102gw4zfg1f8s2' at offset '11'
found reference to '4rrd2p4db74nf732nm98bhd47zqg5k2d' at offset '72'
found reference to 'gk9785yw44w60bpya3bj8il5lc971d2n' at offset '132'
found reference to '686lhcz4bwg3wk09pi1xxjgzbxv7ys5q' at offset '184'
scanning for references for output 'doc' in temp location '/nix/store/m1f6hpxnx8nlqxahyd8ig52lcf1v1l5j-exiv2-0.28.1.drv.chroot/nix/store/xywxl6j0brwykc6hqh0m0rlbry2pj7p9-exiv2-0.28.1-doc'
scanning for references for output 'lib' in temp location '/nix/store/m1f6hpxnx8nlqxahyd8ig52lcf1v1l5j-exiv2-0.28.1.drv.chroot/nix/store/rvr5igdbzrnzmyjk0s2vl7skj1smk2il-exiv2-0.28.1-lib'
found reference to '8py3bfw4k5b6lpxlwi3nmnakihxa63jp' at offset '19133'
found reference to '4zb4ivz3y2sx8xvjbv1wwqzrsbcp3jai' at offset '19198'
found reference to 'gk9785yw44w60bpya3bj8il5lc971d2n' at offset '19258'
found reference to 's5gzrzha72q79v92wqq61x9ir8xiwbxk' at offset '19314'
found reference to 'gqghjch4p1s69sv4mcjksb2kb65rwqjy' at offset '19371'
found reference to '9fy9zzhf613xp0c3jsjxbjq6yp8afrsv' at offset '19433'
found reference to 'rvr5igdbzrnzmyjk0s2vl7skj1smk2il' at offset '1923'
scanning for references for output 'man' in temp location '/nix/store/m1f6hpxnx8nlqxahyd8ig52lcf1v1l5j-exiv2-0.28.1.drv.chroot/nix/store/9n0cnx6yqbslfxjjpgxn4x1k7nl4ypkc-exiv2-0.28.1-man'
scanning for references for output 'out' in temp location '/nix/store/m1f6hpxnx8nlqxahyd8ig52lcf1v1l5j-exiv2-0.28.1.drv.chroot/nix/store/md7my7c0ikc2c4n3sz5lcm7j398c7a9v-exiv2-0.28.1'
found reference to 'gqghjch4p1s69sv4mcjksb2kb65rwqjy' at offset '803'
found reference to 'rvr5igdbzrnzmyjk0s2vl7skj1smk2il' at offset '37687'
found reference to '9fy9zzhf613xp0c3jsjxbjq6yp8afrsv' at offset '37814'
found reference to '1z03dgk82md5zvgaid4m2438682spmgw' at offset '2572'
lock released on '/nix/store/1z03dgk82md5zvgaid4m2438682spmgw-exiv2-0.28.1-dev.lock'
lock released on '/nix/store/9n0cnx6yqbslfxjjpgxn4x1k7nl4ypkc-exiv2-0.28.1-man.lock'
lock released on '/nix/store/md7my7c0ikc2c4n3sz5lcm7j398c7a9v-exiv2-0.28.1.lock'
lock released on '/nix/store/rvr5igdbzrnzmyjk0s2vl7skj1smk2il-exiv2-0.28.1-lib.lock'
lock released on '/nix/store/xywxl6j0brwykc6hqh0m0rlbry2pj7p9-exiv2-0.28.1-doc.lock'
building of '/nix/store/m1f6hpxnx8nlqxahyd8ig52lcf1v1l5j-exiv2-0.28.1.drv^man,out' from .drv file: goal destroyed
error: cycle detected in build of '/nix/store/m1f6hpxnx8nlqxahyd8ig52lcf1v1l5j-exiv2-0.28.1.drv' in the references of output 'dev' from output 'out'
```
Unsure how to best debug this - help appreciated.

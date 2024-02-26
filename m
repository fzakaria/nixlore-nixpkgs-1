From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: nixosTests.activation-etc-overlay-{im,}mutable on aarch64-linux
Date: Mon, 26 Feb 2024 11:34:55 +0000
Message-ID: <291398.c1963935895@nixpkgs.nixlore.dev>
In-Reply-To: <291398@nixpkgs.nixlore.dev>
References: <291398@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/291398#issuecomment-1963935895
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Posting the full log again here because sometimes old ofborg logs no longer load:
```
these 110 derivations will be built:
  /nix/store/0lpqi5n4lng9c8s7qj3fmvc6s0nkzzic-initrd-group.drv
  /nix/store/0vk8pz9szf51bxnjmn5z7959di0hjl28-unit-script-initrd-nixos-activation-start.drv
  /nix/store/4ga7d5m5hg0bak010j1biz0wmbyzqmf2-initrd-bin-env.drv
  /nix/store/52rrc96q30zkqx61wfnm1dfmvxkbjdpg-initrd-nixos.conf.drv
  /nix/store/66hz5wm9vck06i9wfxm1gbfpmgh3h68w-initrd-release.drv
  /nix/store/apl2d1di5qlvcgf7gnarxja11fgrgkb2-initrd-.keep.drv
  /nix/store/wn5pq53ap040spnzbky3i13qy6hjlm03-initrd-udev-rules.drv
  /nix/store/cnds397mav9vm1r4jgiia0wlpryn6dv7-initrd-udev-rules.drv
  /nix/store/dr1xymaqhizvddb2x4qhpflf016mis5a-initrd-nixos.conf.drv
  /nix/store/fzinai05f4i25fa79yz7zlmb88cfkj21-initrd-fstab.drv
  /nix/store/hqykd60b583gykkhfmwzir5d8s9w9hjs-initrd-system.conf.drv
  /nix/store/n8h9vi5a5gfsgz78pp8c84sr9ih54wir-initrd-passwd.drv
  /nix/store/ql45576wrnhpw0x454hi69jsxi4ws1pm-unit-script-panic-on-fail-start.drv
  /nix/store/11pm04kvygjg3sm2nwplh402pa7nj1i0-unit-initrd-switch-root.service.drv
  /nix/store/gq4ik4j1rcmmngx3a0snha2lg85rlg1i-10-qemu-vm.conf.drv
  /nix/store/4y442x8zh63iqn42vnj8ccr2b69k297g-tmpfiles.d.drv
  /nix/store/smfrlfszcssbw1946rsija63f8xkmqm7-system-path.drv
  /nix/store/g3dylx47wvwpkjk9gvzan4v3j77ssmi3-dbus-1.drv
  /nix/store/zi5vx0phlj1rzz10h2x0argiqfdbl7b8-X-Restart-Triggers-dbus.drv
  /nix/store/h753q3dbp3hp9hc2xp711r6cmc4mxkxa-unit-dbus.service.drv
  /nix/store/s76l1bmw613fw8vskrk9l5p932vzrf66-X-Restart-Triggers-systemd-tmpfiles-resetup.drv
  /nix/store/rhcjpdnpianz015aj7bmpmpwpja1wv82-unit-systemd-tmpfiles-resetup.service.drv
  /nix/store/6p2r3gdi02xl0pkx1gvfwia7qdr33mps-system-units.drv
  /nix/store/nxfrz4mibdlsg7a8v86rwwin4hgkkbfz-etc-newgen.drv
  /nix/store/6zbnrjmvjvqldvl3mdsz0x1x7vp4fhvv-unit-dbus.service.drv
  /nix/store/yd0zal7qbmv5hwf11c0gb097jq2nkkvj-user-units.drv
  /nix/store/0fdx4wanrvypy9h1r703c8g981q2f70d-etc-json.drv
  /nix/store/qxfvrqdjjd6pa4jkb766wsj4iwxgm6ib-etc-dump.drv
  /nix/store/cgzs1xl4mzwix28algvg9hqd49kn5w6c-etc-metadata.erofs.drv
  /nix/store/8rkgk7c310rwg521clyp3p0rgm3fi5p1-unit-run-etc-x2dmetadata.mount.drv
  /nix/store/h1kiyg3v7a0kvrkpjmrvpiwsfzzfhxff-unit-rw-store.service.drv
  /nix/store/ic12i1ssm8i5bd7rykd1banl23hiqx9n-unit-sysroot-nix-store.mount.drv
  /nix/store/jlixg5daz4y7b3168lsd7l83n5h1s9a1-unit-initrd.target.drv
  /nix/store/m9vwjy0vkrg23wixxny6w1yqb1h605rh-unit-systemd-tmpfiles-setup-dev.service.drv
  /nix/store/mfcnhfzbd06zhlx8p962d4shxjsly1c8-unit-initrd-nixos-activation.service.drv
  /nix/store/nw6gwz2jgkmzixx2bw86sr1ayq9szqsh-unit-initrd-parse-etc.service.drv
  /nix/store/cc0qbi2z7h54gpdq3zpsidy37vs2gkd9-etc-lowerdir.drv
  /nix/store/sc9931rpsfy3mn4ls64n0wn73mm47fzn-unit-sysroot-etc.mount.drv
  /nix/store/y7cv6lr9axxrc23jhnv4f914gjcagk9n-unit-rw-etc.service.drv
  /nix/store/yp0bpw05rdg7pihnd2183jszlgni47qi-unit-panic-on-fail.service.drv
  /nix/store/ralcjf7dy7zd3ij7rd0z1sw8ir71iy6k-initrd-units.drv
  /nix/store/sz0pqz6x5v5kp5gz96r3r81s53wf87v3-initrd-shells.drv
  /nix/store/w393yyzv5304qqq8vhsrdb7kil0ajc78-initrd-journald.conf.drv
  /nix/store/y4ph44fhhbnp91dbwqb776qn881jgpj6-initrd-shadow.drv
  /nix/store/04qk77mkpgxk98yydbgcvam72nrcgxsp-initrd-linux-6.7.6.drv
  /nix/store/0i0llncj9f93945n7yb1bp0gsgd3ibln-boot.json.drv
  /nix/store/wlk6hspmzky653lp5i3wl2r0vmlh0cwz-system-units.drv
  /nix/store/lwhnvipy2fy14infprlpcr6j0n8drf5h-etc-json.drv
  /nix/store/ylqx30m1d34sg2cik1ijg3fi7k4ci4a7-etc-dump.drv
  /nix/store/jlbdd9f41k1v8vm9kc64xlam2igkrxxi-etc-metadata.erofs.drv
  /nix/store/66q50397r4n2nplc17bn8zglk66gj9f4-unit-run-etc-x2dmetadata.mount.drv
  /nix/store/ll5w175ny70js9q7xkcibsvhxjppb8m5-initrd-units.drv
  /nix/store/gr2z8v0hs0mijnplgx7vjwaq1mri44v2-initrd-linux-6.7.6.drv
  /nix/store/13ww9ilp66hz5v3alspvl71hd1hss0wy-boot.json.drv
  /nix/store/1hzvdv4afsp9y1wmvngrszxrr9rfw300-kernel-modules.drv
  /nix/store/h1wkx8720mkhgh27dd29wv6gykcqvf24-home-directories.conf.drv
  /nix/store/7s6g28f8b0m8m36pf1fadn54x1md0d84-tmpfiles.d.drv
  /nix/store/y0lcvpn4fclp0qsxvwid2ypa8zpwfqal-system-path.drv
  /nix/store/9mg8xdb99fgfqgqnkqrdrrcal36qnp8w-dbus-1.drv
  /nix/store/vsyk56pnvi2lfyzx1kfbqg22lcshcax5-X-Restart-Triggers-dbus.drv
  /nix/store/8fp5p7cfcmhycrr68912whdvyb2z02ag-unit-dbus.service.drv
  /nix/store/945a1r1fdislm4sxkw58lb9klnj66x94-user-units.drv
  /nix/store/s0nzfdh0cfvpbsl0fk4r87jmrnxakf1z-X-Restart-Triggers-systemd-tmpfiles-resetup.drv
  /nix/store/fslqmv3zxvyvidnl26i09h987j9qascr-unit-systemd-tmpfiles-resetup.service.drv
  /nix/store/lsqd5knb4wg5bx8vnn5k3dp2bf1kab64-unit-script-suid-sgid-wrappers-start.drv
  /nix/store/lhbidi7kmlpcyv3cnvqgh8l6a3mxjhhg-unit-suid-sgid-wrappers.service.drv
  /nix/store/yg07qsj1wpk0q13h15a8fqyzf8rr0f46-unit-dbus.service.drv
  /nix/store/9yixqnjpln5galhly0nzw96jsyvd6a6s-system-units.drv
  /nix/store/qsajm46p61db2jamg93d5rzg8dgghvab-etc-json.drv
  /nix/store/fcn7xcdb74g9hyvspxr3n9fq3py1bf2k-etc-dump.drv
  /nix/store/f11v9yakgxb9p21q7fb8si3hm9v60dsc-etc-metadata.erofs.drv
  /nix/store/5q4m5bn095hh2nv569c6h039xryd6w3z-unit-run-etc-x2dmetadata.mount.drv
  /nix/store/xpdd95382q6g2l0hlick2dkvj794hbr7-etc-lowerdir.drv
  /nix/store/w1z2siqhn5a96kpzwf3qkqbqq3cnw35x-unit-sysroot-etc.mount.drv
  /nix/store/rlq0w4b9ms9dhl7ks4pb0pw6ai5apvvm-initrd-units.drv
  /nix/store/1qx59gzxjz2i5y3sial933i8hicgy2ab-initrd-linux-6.7.6.drv
  /nix/store/b1vg50kyr2frd099dbfii64zkbv7cq57-etc.drv
  /nix/store/c7gra4z4b22ivz1afzlqxqqdqfxm6wrh-ensure-all-wrappers-paths-exist.drv
  /nix/store/lcrij7skfnxbh9042c3zj67jnqxsfnj1-boot.json.drv
  /nix/store/3g6db01rc4qdmrfv7bh45y2vp10mxg67-system-path.drv
  /nix/store/p0h7v9q2rr2fxwg7q5hvqn5la2nqwy93-dbus-1.drv
  /nix/store/dhb7cyy9wwn8v2y412sary1hv68sknmy-X-Restart-Triggers-dbus.drv
  /nix/store/anxi5i4364f3j71zzsvsyw3p060pnad8-unit-dbus.service.drv
  /nix/store/gg2canbbivi4v52jrprffncn0qzs14y4-system-units.drv
  /nix/store/ffqflpmh1pp6zmjm6c6jd2qh9lff0dj6-unit-dbus.service.drv
  /nix/store/y48a20yv4n741ivyha3nvzn8i593y9bh-user-units.drv
  /nix/store/7l8njldpqmavraa32ij2py18wczxk81g-etc.drv
  /nix/store/7h9nmf49gxgb79s9w9nhprxginaql9k7-etc-json.drv
  /nix/store/4wjds98ywyz01s8r1ypknkh05yx7bqvb-etc-dump.drv
  /nix/store/lccacqddpvzc3j3fy5jli00f7rrq2h59-etc-metadata.erofs.drv
  /nix/store/9vdpzyi5ms0c6n8nd5bk3klkbzidh122-unit-run-etc-x2dmetadata.mount.drv
  /nix/store/30wljqha8407f2dpy7pcwwmb3rl3pil5-initrd-units.drv
  /nix/store/gxwpz1v2n6sf92ns22r0sk54ljf5laj0-initrd-linux-6.7.6.drv
  /nix/store/zw7v3rjaz6xvvm4gpd344zny5z7d02s0-boot.json.drv
  /nix/store/qnaxdgv1cjvscxcvll0ipacymma257ws-nixos-system-machine-24.05pre-git.drv
  /nix/store/89l9fdy2dja8q4z8jv92gy95d7pfn1sf-nixos-system-machine-24.05pre-git.drv
  /nix/store/bky3ncl5zd0kjz9hkzqnymgblkh8jn4h-closure-info.drv
  /nix/store/2r53hryjsl064smprrv08bb2l02bg88f-run-nixos-vm.drv
  /nix/store/hvqyc9zqgwb34af4ymym41l34f42hd8i-etc.drv
  /nix/store/7k9msd6gvvvsz0pmbx3gvxms1x29yjsx-etc.drv
  /nix/store/ianlc5r67a2vfyz47cyx34h7c2bhf7vr-nixos-system-machine-24.05pre-git.drv
  /nix/store/3c25jj01h8krhxxssfz34ydrpmm3k8n3-nixos-system-machine-24.05pre-git.drv
  /nix/store/ii79yn8vmgjb399blmpq5dq0hghzhm0f-closure-info.drv
  /nix/store/pmwdr13vcmxbjnpamhiyn3qcyyhqgclx-run-nixos-vm.drv
  /nix/store/x446p1jj7k5330lj3rvh11vji46b0f5p-nixos-vm.drv
  /nix/store/4ykf9xlbghhq9vy5kmdxzrgcn01lh2cp-nixos-test-driver-activation-etc-overlay-mutable.drv
  /nix/store/842nx9x86hwbj3p0s9iwprhcwrz6qv3a-vm-test-run-activation-etc-overlay-mutable.drv
  /nix/store/9kg9hlyrry1crf9cqr3i718f6kx5kw94-nixos-vm.drv
  /nix/store/jpf83b2d6dmrsqapwk2zayzm5wfq53lf-nixos-test-driver-activation-etc-overlay-immutable.drv
  /nix/store/vgis2w6zpyzypzdvani9sgcgf5jn7snr-vm-test-run-activation-etc-overlay-immutable.drv
these 7 paths will be fetched (104.10 MiB download, 226.68 MiB unpacked):
  /nix/store/b8q6pw3f02kw9kap69akxhwf9v4f7r2h-build-composefs-dump.py
  /nix/store/z14dx0z5r43yc7k8mhlxww623ldhfdjr-initrd-kmod-blacklist-ubuntu
  /nix/store/jg8yb9s8pqzn5ha19q7p5m4hirwy4ly2-initrd-udev-rules
  /nix/store/3j3cflfvvkxkm0i4yq0rqnkzh7i0frsw-linux-6.7.6
  /nix/store/g1bh25srg69x4kha6zz4ljidy862k3yh-linux-6.7.6-modules-shrunk
  /nix/store/55zprj8h6rpl4w850yvwp6d6fw0jl20d-move-mount-beneath-unstable-2023-11-26
  /nix/store/svm4df30jwbjg0140bap0i2q4gzbmz5m-static-sysusers
copying path '/nix/store/3j3cflfvvkxkm0i4yq0rqnkzh7i0frsw-linux-6.7.6' from 'https://cache.nixos.org'...
copying path '/nix/store/svm4df30jwbjg0140bap0i2q4gzbmz5m-static-sysusers' from 'https://cache.nixos.org'...
copying path '/nix/store/55zprj8h6rpl4w850yvwp6d6fw0jl20d-move-mount-beneath-unstable-2023-11-26' from 'https://cache.nixos.org'...
building '/nix/store/c7gra4z4b22ivz1afzlqxqqdqfxm6wrh-ensure-all-wrappers-paths-exist.drv'...
building '/nix/store/cc0qbi2z7h54gpdq3zpsidy37vs2gkd9-etc-lowerdir.drv'...
building '/nix/store/y0lcvpn4fclp0qsxvwid2ypa8zpwfqal-system-path.drv'...
copying path '/nix/store/z14dx0z5r43yc7k8mhlxww623ldhfdjr-initrd-kmod-blacklist-ubuntu' from 'https://cache.nixos.org'...
copying path '/nix/store/g1bh25srg69x4kha6zz4ljidy862k3yh-linux-6.7.6-modules-shrunk' from 'https://cache.nixos.org'...
building '/nix/store/gq4ik4j1rcmmngx3a0snha2lg85rlg1i-10-qemu-vm.conf.drv'...
building '/nix/store/3g6db01rc4qdmrfv7bh45y2vp10mxg67-system-path.drv'...
building '/nix/store/smfrlfszcssbw1946rsija63f8xkmqm7-system-path.drv'...
building '/nix/store/nxfrz4mibdlsg7a8v86rwwin4hgkkbfz-etc-newgen.drv'...
building '/nix/store/h1wkx8720mkhgh27dd29wv6gykcqvf24-home-directories.conf.drv'...
building '/nix/store/apl2d1di5qlvcgf7gnarxja11fgrgkb2-initrd-.keep.drv'...
building '/nix/store/4ga7d5m5hg0bak010j1biz0wmbyzqmf2-initrd-bin-env.drv'...
building '/nix/store/fzinai05f4i25fa79yz7zlmb88cfkj21-initrd-fstab.drv'...
building '/nix/store/0lpqi5n4lng9c8s7qj3fmvc6s0nkzzic-initrd-group.drv'...
building '/nix/store/w393yyzv5304qqq8vhsrdb7kil0ajc78-initrd-journald.conf.drv'...
building '/nix/store/52rrc96q30zkqx61wfnm1dfmvxkbjdpg-initrd-nixos.conf.drv'...
building '/nix/store/dr1xymaqhizvddb2x4qhpflf016mis5a-initrd-nixos.conf.drv'...
building '/nix/store/n8h9vi5a5gfsgz78pp8c84sr9ih54wir-initrd-passwd.drv'...
building '/nix/store/66hz5wm9vck06i9wfxm1gbfpmgh3h68w-initrd-release.drv'...
building '/nix/store/y4ph44fhhbnp91dbwqb776qn881jgpj6-initrd-shadow.drv'...
building '/nix/store/sz0pqz6x5v5kp5gz96r3r81s53wf87v3-initrd-shells.drv'...
building '/nix/store/0vk8pz9szf51bxnjmn5z7959di0hjl28-unit-script-initrd-nixos-activation-start.drv'...
building '/nix/store/ql45576wrnhpw0x454hi69jsxi4ws1pm-unit-script-panic-on-fail-start.drv'...
building '/nix/store/lsqd5knb4wg5bx8vnn5k3dp2bf1kab64-unit-script-suid-sgid-wrappers-start.drv'...
copying path '/nix/store/jg8yb9s8pqzn5ha19q7p5m4hirwy4ly2-initrd-udev-rules' from 'https://cache.nixos.org'...
building '/nix/store/wn5pq53ap040spnzbky3i13qy6hjlm03-initrd-udev-rules.drv'...
building '/nix/store/11pm04kvygjg3sm2nwplh402pa7nj1i0-unit-initrd-switch-root.service.drv'...
building '/nix/store/jlixg5daz4y7b3168lsd7l83n5h1s9a1-unit-initrd.target.drv'...
building '/nix/store/y7cv6lr9axxrc23jhnv4f914gjcagk9n-unit-rw-etc.service.drv'...
building '/nix/store/h1kiyg3v7a0kvrkpjmrvpiwsfzzfhxff-unit-rw-store.service.drv'...
building '/nix/store/ic12i1ssm8i5bd7rykd1banl23hiqx9n-unit-sysroot-nix-store.mount.drv'...
building '/nix/store/m9vwjy0vkrg23wixxny6w1yqb1h605rh-unit-systemd-tmpfiles-setup-dev.service.drv'...
copying path '/nix/store/b8q6pw3f02kw9kap69akxhwf9v4f7r2h-build-composefs-dump.py' from 'https://cache.nixos.org'...
Checking that Nix store paths of all wrapped programs exist... OK
created 6451 symlinks in user environment
created 6395 symlinks in user environment
created 6395 symlinks in user environment
created 301 symlinks in user environment
building '/nix/store/hqykd60b583gykkhfmwzir5d8s9w9hjs-initrd-system.conf.drv'...
building '/nix/store/4y442x8zh63iqn42vnj8ccr2b69k297g-tmpfiles.d.drv'...
building '/nix/store/7s6g28f8b0m8m36pf1fadn54x1md0d84-tmpfiles.d.drv'...
building '/nix/store/mfcnhfzbd06zhlx8p962d4shxjsly1c8-unit-initrd-nixos-activation.service.drv'...
building '/nix/store/nw6gwz2jgkmzixx2bw86sr1ayq9szqsh-unit-initrd-parse-etc.service.drv'...
building '/nix/store/yp0bpw05rdg7pihnd2183jszlgni47qi-unit-panic-on-fail.service.drv'...
building '/nix/store/lhbidi7kmlpcyv3cnvqgh8l6a3mxjhhg-unit-suid-sgid-wrappers.service.drv'...
building '/nix/store/sc9931rpsfy3mn4ls64n0wn73mm47fzn-unit-sysroot-etc.mount.drv'...
building '/nix/store/xpdd95382q6g2l0hlick2dkvj794hbr7-etc-lowerdir.drv'...
building '/nix/store/s0nzfdh0cfvpbsl0fk4r87jmrnxakf1z-X-Restart-Triggers-systemd-tmpfiles-resetup.drv'...
building '/nix/store/s76l1bmw613fw8vskrk9l5p932vzrf66-X-Restart-Triggers-systemd-tmpfiles-resetup.drv'...
building '/nix/store/9mg8xdb99fgfqgqnkqrdrrcal36qnp8w-dbus-1.drv'...
building '/nix/store/g3dylx47wvwpkjk9gvzan4v3j77ssmi3-dbus-1.drv'...
building '/nix/store/p0h7v9q2rr2fxwg7q5hvqn5la2nqwy93-dbus-1.drv'...
building '/nix/store/cnds397mav9vm1r4jgiia0wlpryn6dv7-initrd-udev-rules.drv'...
building '/nix/store/vsyk56pnvi2lfyzx1kfbqg22lcshcax5-X-Restart-Triggers-dbus.drv'...
building '/nix/store/zi5vx0phlj1rzz10h2x0argiqfdbl7b8-X-Restart-Triggers-dbus.drv'...
building '/nix/store/w1z2siqhn5a96kpzwf3qkqbqq3cnw35x-unit-sysroot-etc.mount.drv'...
building '/nix/store/fslqmv3zxvyvidnl26i09h987j9qascr-unit-systemd-tmpfiles-resetup.service.drv'...
building '/nix/store/rhcjpdnpianz015aj7bmpmpwpja1wv82-unit-systemd-tmpfiles-resetup.service.drv'...
Adding rules for package /nix/store/jg8yb9s8pqzn5ha19q7p5m4hirwy4ly2-initrd-udev-rules
Copying /nix/store/jg8yb9s8pqzn5ha19q7p5m4hirwy4ly2-initrd-udev-rules/etc/udev/rules.d/60-cdrom_id.rules to /nix/store/xx926pq56ahhnxgfzq0bgm3msi6j73dl-initrd-udev-rules/60-cdrom_id.rules
Copying /nix/store/jg8yb9s8pqzn5ha19q7p5m4hirwy4ly2-initrd-udev-rules/etc/udev/rules.d/60-persistent-storage.rules to /nix/store/xx926pq56ahhnxgfzq0bgm3msi6j73dl-initrd-udev-rules/60-persistent-storage.rules
Copying /nix/store/jg8yb9s8pqzn5ha19q7p5m4hirwy4ly2-initrd-udev-rules/etc/udev/rules.d/75-net-description.rules to /nix/store/xx926pq56ahhnxgfzq0bgm3msi6j73dl-initrd-udev-rules/75-net-description.rules
Copying /nix/store/jg8yb9s8pqzn5ha19q7p5m4hirwy4ly2-initrd-udev-rules/etc/udev/rules.d/80-drivers.rules to /nix/store/xx926pq56ahhnxgfzq0bgm3msi6j73dl-initrd-udev-rules/80-drivers.rules
Copying /nix/store/jg8yb9s8pqzn5ha19q7p5m4hirwy4ly2-initrd-udev-rules/etc/udev/rules.d/80-net-setup-link.rules to /nix/store/xx926pq56ahhnxgfzq0bgm3msi6j73dl-initrd-udev-rules/80-net-setup-link.rules
Adding rules for package /nix/store/q317ac6m605yhh93cp24z7pn43apzahr-initrd-udev-rules
Copying /nix/store/q317ac6m605yhh93cp24z7pn43apzahr-initrd-udev-rules/etc/udev/rules.d/99-local.rules to /nix/store/xx926pq56ahhnxgfzq0bgm3msi6j73dl-initrd-udev-rules/99-local.rules
substituteStream(): WARNING: pattern /run/current-system/systemd doesn't match anything in file '/nix/store/xx926pq56ahhnxgfzq0bgm3msi6j73dl-initrd-udev-rules/00-path.rules'
substituteStream(): WARNING: pattern /run/current-system/systemd doesn't match anything in file '/nix/store/xx926pq56ahhnxgfzq0bgm3msi6j73dl-initrd-udev-rules/60-cdrom_id.rules'
substituteStream(): WARNING: pattern /run/current-system/systemd doesn't match anything in file '/nix/store/xx926pq56ahhnxgfzq0bgm3msi6j73dl-initrd-udev-rules/60-persistent-storage.rules'
substituteStream(): WARNING: pattern /run/current-system/systemd doesn't match anything in file '/nix/store/xx926pq56ahhnxgfzq0bgm3msi6j73dl-initrd-udev-rules/75-net-description.rules'
substituteStream(): WARNING: pattern /run/current-system/systemd doesn't match anything in file '/nix/store/xx926pq56ahhnxgfzq0bgm3msi6j73dl-initrd-udev-rules/80-drivers.rules'
substituteStream(): WARNING: pattern /run/current-system/systemd doesn't match anything in file '/nix/store/xx926pq56ahhnxgfzq0bgm3msi6j73dl-initrd-udev-rules/80-net-setup-link.rules'
substituteStream(): WARNING: pattern /run/current-system/systemd doesn't match anything in file '/nix/store/xx926pq56ahhnxgfzq0bgm3msi6j73dl-initrd-udev-rules/99-local.rules'
Checking that all programs called by relative paths in udev rules exist in /nix/store/silmhfrd19qkna8dknyn2wn7pckp393a-systemd-255.2/lib/udev... OK
Checking that all programs called by absolute paths in udev rules exist... grep: warning: stray \ before /
OK
building '/nix/store/dhb7cyy9wwn8v2y412sary1hv68sknmy-X-Restart-Triggers-dbus.drv'...
building '/nix/store/6zbnrjmvjvqldvl3mdsz0x1x7vp4fhvv-unit-dbus.service.drv'...
building '/nix/store/8fp5p7cfcmhycrr68912whdvyb2z02ag-unit-dbus.service.drv'...
building '/nix/store/h753q3dbp3hp9hc2xp711r6cmc4mxkxa-unit-dbus.service.drv'...
building '/nix/store/yg07qsj1wpk0q13h15a8fqyzf8rr0f46-unit-dbus.service.drv'...
building '/nix/store/wlk6hspmzky653lp5i3wl2r0vmlh0cwz-system-units.drv'...
building '/nix/store/anxi5i4364f3j71zzsvsyw3p060pnad8-unit-dbus.service.drv'...
building '/nix/store/ffqflpmh1pp6zmjm6c6jd2qh9lff0dj6-unit-dbus.service.drv'...
building '/nix/store/945a1r1fdislm4sxkw58lb9klnj66x94-user-units.drv'...
building '/nix/store/yd0zal7qbmv5hwf11c0gb097jq2nkkvj-user-units.drv'...
building '/nix/store/6p2r3gdi02xl0pkx1gvfwia7qdr33mps-system-units.drv'...
building '/nix/store/9yixqnjpln5galhly0nzw96jsyvd6a6s-system-units.drv'...
building '/nix/store/gg2canbbivi4v52jrprffncn0qzs14y4-system-units.drv'...
building '/nix/store/y48a20yv4n741ivyha3nvzn8i593y9bh-user-units.drv'...
building '/nix/store/lwhnvipy2fy14infprlpcr6j0n8drf5h-etc-json.drv'...
building '/nix/store/hvqyc9zqgwb34af4ymym41l34f42hd8i-etc.drv'...
building '/nix/store/ylqx30m1d34sg2cik1ijg3fi7k4ci4a7-etc-dump.drv'...
building '/nix/store/1hzvdv4afsp9y1wmvngrszxrr9rfw300-kernel-modules.drv'...
Building composefs dump...
/bashrc
/binfmt.d
/binfmt.d/nixos.conf
/dbus-1
/default
/default/useradd
/dhcpcd.conf
/dhcpcd.exit-hook
/fonts
/fstab
/fuse.conf
/host.conf
/hostname
/hosts
/inputrc
/issue
/kbd
/locale.conf
/login.defs
/lsb-release
/lvm
/lvm/lvm.conf
/man_db.conf
/modprobe.d
/modprobe.d/debian.conf
/modprobe.d/firmware.conf
/modprobe.d/nixos.conf
/modprobe.d/systemd.conf
/modprobe.d/ubuntu.conf
/modules-load.d
/modules-load.d/nixos.conf
/nanorc
/netgroup
/nix
/nix/nix.conf
/nix/registry.json
/nscd.conf
/nsswitch.conf
/os-release
/pam
/pam.d
/pam.d/chfn
/pam.d/chpasswd
/pam.d/chsh
/pam.d/groupadd
/pam.d/groupdel
/pam.d/groupmems
/pam.d/groupmod
/pam.d/i3lock
/pam.d/i3lock-color
/pam.d/login
/pam.d/other
/pam.d/passwd
/pam.d/runuser
/pam.d/runuser-l
/pam.d/su
/pam.d/sudo
/pam.d/systemd-user
/pam.d/useradd
/pam.d/userdel
/pam.d/usermod
/pam.d/vlock
/pam.d/xlock
/pam.d/xscreensaver
/pam/environment
/pki
/pki/tls
/pki/tls/certs
/pki/tls/certs/ca-bundle.crt
/profile
/protocols
/resolvconf.conf
/rpc
/samba
/samba/smb.conf
/services
/set-environment
/shells
/ssh
/ssh/ssh_config
/ssh/ssh_known_hosts
/ssl
/ssl/certs
/ssl/certs/ca-bundle.crt
/ssl/certs/ca-certificates.crt
/ssl/trust-source
/sudoers
/sysctl.d
/sysctl.d/50-coredump.conf
/sysctl.d/50-default.conf
/sysctl.d/60-nixos.conf
/systemd
/systemd/coredump.conf
/systemd/journald.conf
/systemd/logind.conf
/systemd/network
/systemd/network/40-eth1.link
/systemd/oomd.conf
/systemd/sleep.conf
/systemd/system
/systemd/system-generators
/systemd/system-shutdown
/systemd/system.conf
/systemd/user
/systemd/user.conf
/terminfo
/tmpfiles.d
/tmpfiles.d/00-nixos.conf
/tmpfiles.d/10-qemu-vm.conf
/tmpfiles.d/home.conf
/tmpfiles.d/journal-nocow.conf
/tmpfiles.d/lvm2.conf
/tmpfiles.d/nix-daemon.conf
/tmpfiles.d/portables.conf
/tmpfiles.d/static-nodes-permissions.conf
/tmpfiles.d/systemd-nologin.conf
/tmpfiles.d/systemd-nspawn.conf
/tmpfiles.d/systemd-tmp.conf
/tmpfiles.d/systemd.conf
/tmpfiles.d/tmp.conf
/tmpfiles.d/var.conf
/tmpfiles.d/x11.conf
/udev
/udev/hwdb.bin
/udev/rules.d
/vconsole.conf
/zoneinfo
building '/nix/store/jlbdd9f41k1v8vm9kc64xlam2igkrxxi-etc-metadata.erofs.drv'...
created 4 symlinks in user environment
kernel version is 6.7.6
building '/nix/store/0fdx4wanrvypy9h1r703c8g981q2f70d-etc-json.drv'...
building '/nix/store/7h9nmf49gxgb79s9w9nhprxginaql9k7-etc-json.drv'...
building '/nix/store/7k9msd6gvvvsz0pmbx3gvxms1x29yjsx-etc.drv'...
building '/nix/store/7l8njldpqmavraa32ij2py18wczxk81g-etc.drv'...
building '/nix/store/4wjds98ywyz01s8r1ypknkh05yx7bqvb-etc-dump.drv'...
building '/nix/store/qxfvrqdjjd6pa4jkb766wsj4iwxgm6ib-etc-dump.drv'...
building '/nix/store/qsajm46p61db2jamg93d5rzg8dgghvab-etc-json.drv'...
building '/nix/store/b1vg50kyr2frd099dbfii64zkbv7cq57-etc.drv'...
building '/nix/store/66q50397r4n2nplc17bn8zglk66gj9f4-unit-run-etc-x2dmetadata.mount.drv'...
Building composefs dump...
/bashrc
/binfmt.d
/binfmt.d/nixos.conf
/dbus-1
/default
/default/useradd
/dhcpcd.conf
/dhcpcd.exit-hook
/fonts
/fstab
/fuse.conf
/group
/gshadow
/host.conf
/hostname
/hosts
/inputrc
/issue
/kbd
/locale.conf
/login.defs
/lsb-release
/lvm
/lvm/lvm.conf
/man_db.conf
/modprobe.d
/modprobe.d/debian.conf
/modprobe.d/firmware.conf
/modprobe.d/nixos.conf
/modprobe.d/systemd.conf
/modprobe.d/ubuntu.conf
/modules-load.d
/modules-load.d/nixos.conf
/nanorc
/netgroup
/newgen
/nix
/nix/nix.conf
/nix/registry.json
/nscd.conf
/nsswitch.conf
/os-release
/pam
/pam.d
/pam.d/chfn
/pam.d/chpasswd
/pam.d/chsh
/pam.d/groupadd
/pam.d/groupdel
/pam.d/groupmems
/pam.d/groupmod
/pam.d/i3lock
/pam.d/i3lock-color
/pam.d/login
/pam.d/other
/pam.d/passwd
/pam.d/runuser
/pam.d/runuser-l
/pam.d/su
/pam.d/sudo
/pam.d/systemd-user
/pam.d/useradd
/pam.d/userdel
/pam.d/usermod
/pam.d/vlock
/pam.d/xlock
/pam.d/xscreensaver
/pam/environment
/passwd
/pki
/pki/tls
/pki/tls/certs
/pki/tls/certs/ca-bundle.crt
/profile
/protocols
/resolvconf.conf
/rpc
/samba
/samba/smb.conf
/services
/set-environment
/shadow
/shells
/ssh
/ssh/ssh_config
/ssh/ssh_known_hosts
/ssl
/ssl/certs
/ssl/certs/ca-bundle.crt
/ssl/certs/ca-certificates.crt
/ssl/trust-source
/sudoers
/sysctl.d
/sysctl.d/50-coredump.conf
/sysctl.d/50-default.conf
/sysctl.d/60-nixos.conf
/systemd
/systemd/coredump.conf
/systemd/journald.conf
/systemd/logind.conf
/systemd/network
/systemd/network/40-eth1.link
/systemd/oomd.conf
/systemd/sleep.conf
/systemd/system
/systemd/system-generators
/systemd/system-shutdown
/systemd/system.conf
/systemd/user
/systemd/user.conf
/terminfo
/tmpfiles.d
/tmpfiles.d/00-nixos.conf
/tmpfiles.d/10-qemu-vm.conf
/tmpfiles.d/home-directories.conf
/tmpfiles.d/home.conf
/tmpfiles.d/journal-nocow.conf
/tmpfiles.d/lvm2.conf
/tmpfiles.d/nix-daemon.conf
/tmpfiles.d/portables.conf
/tmpfiles.d/static-nodes-permissions.conf
/tmpfiles.d/systemd-nologin.conf
/tmpfiles.d/systemd-nspawn.conf
/tmpfiles.d/systemd-tmp.conf
/tmpfiles.d/systemd.conf
/tmpfiles.d/tmp.conf
/tmpfiles.d/var.conf
/tmpfiles.d/x11.conf
/udev
/udev/hwdb.bin
/udev/rules.d
/vconsole.conf
/zoneinfo
Building composefs dump...
/bashrc
/binfmt.d
/binfmt.d/nixos.conf
/dbus-1
/default
/default/useradd
/dhcpcd.conf
/dhcpcd.exit-hook
/fonts
/fstab
/fuse.conf
/host.conf
/hostname
/hosts
/inputrc
/issue
/kbd
/locale.conf
/login.defs
/lsb-release
/lvm
/lvm/lvm.conf
/man_db.conf
/modprobe.d
/modprobe.d/debian.conf
/modprobe.d/firmware.conf
/modprobe.d/nixos.conf
/modprobe.d/systemd.conf
/modprobe.d/ubuntu.conf
/modules-load.d
/modules-load.d/nixos.conf
/nanorc
/netgroup
/newgen
/nix
/nix/nix.conf
/nix/registry.json
/nscd.conf
/nsswitch.conf
/os-release
/pam
/pam.d
/pam.d/chfn
/pam.d/chpasswd
/pam.d/chsh
/pam.d/groupadd
/pam.d/groupdel
/pam.d/groupmems
/pam.d/groupmod
/pam.d/i3lock
/pam.d/i3lock-color
/pam.d/login
/pam.d/other
/pam.d/passwd
/pam.d/runuser
/pam.d/runuser-l
/pam.d/su
/pam.d/sudo
/pam.d/systemd-user
/pam.d/useradd
/pam.d/userdel
/pam.d/usermod
/pam.d/vlock
/pam.d/xlock
/pam.d/xscreensaver
/pam/environment
/pki
/pki/tls
/pki/tls/certs
/pki/tls/certs/ca-bundle.crt
/profile
/protocols
/resolvconf.conf
/rpc
/samba
/samba/smb.conf
/services
/set-environment
/shells
/ssh
/ssh/ssh_config
/ssh/ssh_known_hosts
/ssl
/ssl/certs
/ssl/certs/ca-bundle.crt
/ssl/certs/ca-certificates.crt
/ssl/trust-source
/sudoers
/sysctl.d
/sysctl.d/50-coredump.conf
/sysctl.d/50-default.conf
/sysctl.d/60-nixos.conf
/systemd
/systemd/coredump.conf
/systemd/journald.conf
/systemd/logind.conf
/systemd/network
/systemd/network/40-eth1.link
/systemd/oomd.conf
/systemd/sleep.conf
/systemd/system
/systemd/system-generators
/systemd/system-shutdown
/systemd/system.conf
/systemd/user
/systemd/user.conf
/terminfo
/tmpfiles.d
/tmpfiles.d/00-nixos.conf
/tmpfiles.d/10-qemu-vm.conf
/tmpfiles.d/home.conf
/tmpfiles.d/journal-nocow.conf
/tmpfiles.d/lvm2.conf
/tmpfiles.d/nix-daemon.conf
/tmpfiles.d/portables.conf
/tmpfiles.d/static-nodes-permissions.conf
/tmpfiles.d/systemd-nologin.conf
/tmpfiles.d/systemd-nspawn.conf
/tmpfiles.d/systemd-tmp.conf
/tmpfiles.d/systemd.conf
/tmpfiles.d/tmp.conf
/tmpfiles.d/var.conf
/tmpfiles.d/x11.conf
/udev
/udev/hwdb.bin
/udev/rules.d
/vconsole.conf
/zoneinfo
building '/nix/store/fcn7xcdb74g9hyvspxr3n9fq3py1bf2k-etc-dump.drv'...
building '/nix/store/cgzs1xl4mzwix28algvg9hqd49kn5w6c-etc-metadata.erofs.drv'...
building '/nix/store/lccacqddpvzc3j3fy5jli00f7rrq2h59-etc-metadata.erofs.drv'...
building '/nix/store/ll5w175ny70js9q7xkcibsvhxjppb8m5-initrd-units.drv'...
Building composefs dump...
/bashrc
/binfmt.d
/binfmt.d/nixos.conf
/dbus-1
/default
/default/useradd
/dhcpcd.conf
/dhcpcd.exit-hook
/fonts
/fstab
/fuse.conf
/group
/gshadow
/host.conf
/hostname
/hosts
/inputrc
/issue
/kbd
/locale.conf
/login.defs
/lsb-release
/lvm
/lvm/lvm.conf
/man_db.conf
/modprobe.d
/modprobe.d/debian.conf
/modprobe.d/firmware.conf
/modprobe.d/nixos.conf
/modprobe.d/systemd.conf
/modprobe.d/ubuntu.conf
/modules-load.d
/modules-load.d/nixos.conf
/nanorc
/netgroup
/nix
/nix/nix.conf
/nix/registry.json
/nscd.conf
/nsswitch.conf
/os-release
/pam
/pam.d
/pam.d/chfn
/pam.d/chpasswd
/pam.d/chsh
/pam.d/groupadd
/pam.d/groupdel
/pam.d/groupmems
/pam.d/groupmod
/pam.d/i3lock
/pam.d/i3lock-color
/pam.d/login
/pam.d/other
/pam.d/passwd
/pam.d/runuser
/pam.d/runuser-l
/pam.d/su
/pam.d/sudo
/pam.d/systemd-user
/pam.d/useradd
/pam.d/userdel
/pam.d/usermod
/pam.d/vlock
/pam.d/xlock
/pam.d/xscreensaver
/pam/environment
/passwd
/pki
/pki/tls
/pki/tls/certs
/pki/tls/certs/ca-bundle.crt
/profile
/protocols
/resolvconf.conf
/rpc
/samba
/samba/smb.conf
/services
/set-environment
/shadow
/shells
/ssh
/ssh/ssh_config
/ssh/ssh_known_hosts
/ssl
/ssl/certs
/ssl/certs/ca-bundle.crt
/ssl/certs/ca-certificates.crt
/ssl/trust-source
/sudoers
/sysctl.d
/sysctl.d/50-coredump.conf
/sysctl.d/50-default.conf
/sysctl.d/60-nixos.conf
/systemd
/systemd/coredump.conf
/systemd/journald.conf
/systemd/logind.conf
/systemd/network
/systemd/network/40-eth1.link
/systemd/oomd.conf
/systemd/sleep.conf
/systemd/system
/systemd/system-generators
/systemd/system-shutdown
/systemd/system.conf
/systemd/user
/systemd/user.conf
/terminfo
/tmpfiles.d
/tmpfiles.d/00-nixos.conf
/tmpfiles.d/10-qemu-vm.conf
/tmpfiles.d/home-directories.conf
/tmpfiles.d/home.conf
/tmpfiles.d/journal-nocow.conf
/tmpfiles.d/lvm2.conf
/tmpfiles.d/nix-daemon.conf
/tmpfiles.d/portables.conf
/tmpfiles.d/static-nodes-permissions.conf
/tmpfiles.d/systemd-nologin.conf
/tmpfiles.d/systemd-nspawn.conf
/tmpfiles.d/systemd-tmp.conf
/tmpfiles.d/systemd.conf
/tmpfiles.d/tmp.conf
/tmpfiles.d/var.conf
/tmpfiles.d/x11.conf
/udev
/udev/hwdb.bin
/udev/rules.d
/vconsole.conf
/zoneinfo
building '/nix/store/8rkgk7c310rwg521clyp3p0rgm3fi5p1-unit-run-etc-x2dmetadata.mount.drv'...
building '/nix/store/f11v9yakgxb9p21q7fb8si3hm9v60dsc-etc-metadata.erofs.drv'...
building '/nix/store/9vdpzyi5ms0c6n8nd5bk3klkbzidh122-unit-run-etc-x2dmetadata.mount.drv'...
building '/nix/store/ralcjf7dy7zd3ij7rd0z1sw8ir71iy6k-initrd-units.drv'...
building '/nix/store/30wljqha8407f2dpy7pcwwmb3rl3pil5-initrd-units.drv'...
building '/nix/store/5q4m5bn095hh2nv569c6h039xryd6w3z-unit-run-etc-x2dmetadata.mount.drv'...
building '/nix/store/gr2z8v0hs0mijnplgx7vjwaq1mri44v2-initrd-linux-6.7.6.drv'...
building '/nix/store/rlq0w4b9ms9dhl7ks4pb0pw6ai5apvvm-initrd-units.drv'...
/bin -> /nix/store/4l7x664wk1z0mdgqjsb4jns0h4g3h35z-initrd-bin-env/bin
/etc/group -> /nix/store/gmslqds8mkq2i1sl6m88712kbf0fl2zb-initrd-group
/etc/initrd-release -> /nix/store/61cpgbikrwcp0w2wvy1cq0m3gp3254aa-initrd-release
/etc/kbd/keymaps -> /nix/store/65y57jsdqx2j8kg1vr6lyfvidchcx2mp-console-env/share/keymaps
/etc/modprobe.d/debian.conf -> /nix/store/kar9xgba1v1603hr181f8nrhpq80244y-kmod-debian-aliases.conf-30+20230601-2
/etc/modprobe.d/nixos.conf -> /nix/store/xlik242qnx6q12w4li22s3ckdiyv00wr-etc-modprobe.d-nixos.conf
/etc/modprobe.d/systemd.conf -> /nix/store/silmhfrd19qkna8dknyn2wn7pckp393a-systemd-255.2/lib/modprobe.d/systemd.conf
/etc/modprobe.d/ubuntu.conf -> /nix/store/z14dx0z5r43yc7k8mhlxww623ldhfdjr-initrd-kmod-blacklist-ubuntu
/etc/modules-load.d/nixos.conf -> /nix/store/q72nm4c0fn3pczpbpq9xy2fm85knjs2h-initrd-nixos.conf
/etc/os-release -> /nix/store/61cpgbikrwcp0w2wvy1cq0m3gp3254aa-initrd-release
/etc/passwd -> /nix/store/npqgkkb43qa4kka0n6pykpkls31ic8ng-initrd-passwd
/etc/shadow -> /nix/store/6yzjm38ynhckza10inkmhis9a7v9ar95-initrd-shadow
/etc/shells -> /nix/store/ap3kz01zik6dyhc7cacs55vl1xmqwqfd-initrd-shells
/etc/sysctl.d/nixos.conf -> /nix/store/zzxzpj0sd2any7l9v5dkyvhfzcbg189r-initrd-nixos.conf
/etc/systemd/journald.conf -> /nix/store/q2s53wp2i6is0qvv665n8iskjk11h9f7-initrd-journald.conf
/etc/systemd/network/40-eth1.link -> /nix/store/s491j84jq5qfz6bwqzj13sllmi170fz7-unit-40-eth1.link/40-eth1.link
/etc/systemd/system -> /nix/store/3ha5nwi2apnrk9lr6iwsj6wxpm22gi7b-initrd-units
/etc/systemd/system.conf -> /nix/store/yfsmpcfl88m8ivalch2yfd1fzhs4gf2k-initrd-system.conf
/etc/udev/rules.d -> /nix/store/xx926pq56ahhnxgfzq0bgm3msi6j73dl-initrd-udev-rules
/etc/vconsole.conf -> /nix/store/vkjrimj7qqfc9m6bpqjnvxq3f3gcsg2r-vconsole.conf
/init -> /nix/store/silmhfrd19qkna8dknyn2wn7pckp393a-systemd-255.2/lib/systemd/systemd
/lib -> /nix/store/g1bh25srg69x4kha6zz4ljidy862k3yh-linux-6.7.6-modules-shrunk/lib
/sbin -> /nix/store/4l7x664wk1z0mdgqjsb4jns0h4g3h35z-initrd-bin-env/sbin
/tmp/.keep -> /nix/store/dbp9wf73qxwvgyy0271pw9y6pzsakn9b-initrd-.keep
building '/nix/store/04qk77mkpgxk98yydbgcvam72nrcgxsp-initrd-linux-6.7.6.drv'...
building '/nix/store/gxwpz1v2n6sf92ns22r0sk54ljf5laj0-initrd-linux-6.7.6.drv'...
Warning: Couldn't satisfy dependency libc.so.6 for "/nix/store/16q40h11sl487l8mmb5rrbbfhpi1xq85-glibc-2.38-44/lib/libnss_files.so.2"
/bin -> /nix/store/4l7x664wk1z0mdgqjsb4jns0h4g3h35z-initrd-bin-env/bin
/etc/group -> /nix/store/gmslqds8mkq2i1sl6m88712kbf0fl2zb-initrd-group
/etc/initrd-release -> /nix/store/61cpgbikrwcp0w2wvy1cq0m3gp3254aa-initrd-release
/etc/kbd/keymaps -> /nix/store/65y57jsdqx2j8kg1vr6lyfvidchcx2mp-console-env/share/keymaps
/etc/modprobe.d/debian.conf -> /nix/store/kar9xgba1v1603hr181f8nrhpq80244y-kmod-debian-aliases.conf-30+20230601-2
/etc/modprobe.d/nixos.conf -> /nix/store/xlik242qnx6q12w4li22s3ckdiyv00wr-etc-modprobe.d-nixos.conf
/etc/modprobe.d/systemd.conf -> /nix/store/silmhfrd19qkna8dknyn2wn7pckp393a-systemd-255.2/lib/modprobe.d/systemd.conf
/etc/modprobe.d/ubuntu.conf -> /nix/store/z14dx0z5r43yc7k8mhlxww623ldhfdjr-initrd-kmod-blacklist-ubuntu
/etc/modules-load.d/nixos.conf -> /nix/store/q72nm4c0fn3pczpbpq9xy2fm85knjs2h-initrd-nixos.conf
/etc/os-release -> /nix/store/61cpgbikrwcp0w2wvy1cq0m3gp3254aa-initrd-release
/etc/passwd -> /nix/store/npqgkkb43qa4kka0n6pykpkls31ic8ng-initrd-passwd
/etc/shadow -> /nix/store/6yzjm38ynhckza10inkmhis9a7v9ar95-initrd-shadow
/etc/shells -> /nix/store/ap3kz01zik6dyhc7cacs55vl1xmqwqfd-initrd-shells
/etc/sysctl.d/nixos.conf -> /nix/store/zzxzpj0sd2any7l9v5dkyvhfzcbg189r-initrd-nixos.conf
/etc/systemd/journald.conf -> /nix/store/q2s53wp2i6is0qvv665n8iskjk11h9f7-initrd-journald.conf
/etc/systemd/network/40-eth1.link -> /nix/store/s491j84jq5qfz6bwqzj13sllmi170fz7-unit-40-eth1.link/40-eth1.link
/etc/systemd/system -> /nix/store/h4aq6k47j18a49l3k343riilj2ygcc9j-initrd-units
/etc/systemd/system.conf -> /nix/store/yfsmpcfl88m8ivalch2yfd1fzhs4gf2k-initrd-system.conf
/etc/udev/rules.d -> /nix/store/xx926pq56ahhnxgfzq0bgm3msi6j73dl-initrd-udev-rules
/etc/vconsole.conf -> /nix/store/vkjrimj7qqfc9m6bpqjnvxq3f3gcsg2r-vconsole.conf
/init -> /nix/store/silmhfrd19qkna8dknyn2wn7pckp393a-systemd-255.2/lib/systemd/systemd
/lib -> /nix/store/g1bh25srg69x4kha6zz4ljidy862k3yh-linux-6.7.6-modules-shrunk/lib
/sbin -> /nix/store/4l7x664wk1z0mdgqjsb4jns0h4g3h35z-initrd-bin-env/sbin
/tmp/.keep -> /nix/store/dbp9wf73qxwvgyy0271pw9y6pzsakn9b-initrd-.keep
Warning: Couldn't satisfy dependency libsystemd-shared-255.so for "/nix/store/silmhfrd19qkna8dknyn2wn7pckp393a-systemd-255.2/lib/systemd/libsystemd-core-255.so"
Warning: Couldn't satisfy dependency libc.so.6 for "/nix/store/16q40h11sl487l8mmb5rrbbfhpi1xq85-glibc-2.38-44/lib/libnss_files.so.2"
/bin -> /nix/store/4l7x664wk1z0mdgqjsb4jns0h4g3h35z-initrd-bin-env/bin
/etc/group -> /nix/store/gmslqds8mkq2i1sl6m88712kbf0fl2zb-initrd-group
/etc/initrd-release -> /nix/store/61cpgbikrwcp0w2wvy1cq0m3gp3254aa-initrd-release
/etc/kbd/keymaps -> /nix/store/65y57jsdqx2j8kg1vr6lyfvidchcx2mp-console-env/share/keymaps
/etc/modprobe.d/debian.conf -> /nix/store/kar9xgba1v1603hr181f8nrhpq80244y-kmod-debian-aliases.conf-30+20230601-2
/etc/modprobe.d/nixos.conf -> /nix/store/xlik242qnx6q12w4li22s3ckdiyv00wr-etc-modprobe.d-nixos.conf
/etc/modprobe.d/systemd.conf -> /nix/store/silmhfrd19qkna8dknyn2wn7pckp393a-systemd-255.2/lib/modprobe.d/systemd.conf
/etc/modprobe.d/ubuntu.conf -> /nix/store/z14dx0z5r43yc7k8mhlxww623ldhfdjr-initrd-kmod-blacklist-ubuntu
/etc/modules-load.d/nixos.conf -> /nix/store/q72nm4c0fn3pczpbpq9xy2fm85knjs2h-initrd-nixos.conf
/etc/os-release -> /nix/store/61cpgbikrwcp0w2wvy1cq0m3gp3254aa-initrd-release
/etc/passwd -> /nix/store/npqgkkb43qa4kka0n6pykpkls31ic8ng-initrd-passwd
/etc/shadow -> /nix/store/6yzjm38ynhckza10inkmhis9a7v9ar95-initrd-shadow
/etc/shells -> /nix/store/ap3kz01zik6dyhc7cacs55vl1xmqwqfd-initrd-shells
/etc/sysctl.d/nixos.conf -> /nix/store/zzxzpj0sd2any7l9v5dkyvhfzcbg189r-initrd-nixos.conf
/etc/systemd/journald.conf -> /nix/store/q2s53wp2i6is0qvv665n8iskjk11h9f7-initrd-journald.conf
/etc/systemd/network/40-eth1.link -> /nix/store/s491j84jq5qfz6bwqzj13sllmi170fz7-unit-40-eth1.link/40-eth1.link
/etc/systemd/system -> /nix/store/828zq42lx4x9zk0mgh6bxr2nkwv7jndk-initrd-units
/etc/systemd/system.conf -> /nix/store/yfsmpcfl88m8ivalch2yfd1fzhs4gf2k-initrd-system.conf
/etc/udev/rules.d -> /nix/store/xx926pq56ahhnxgfzq0bgm3msi6j73dl-initrd-udev-rules
/etc/vconsole.conf -> /nix/store/vkjrimj7qqfc9m6bpqjnvxq3f3gcsg2r-vconsole.conf
/init -> /nix/store/silmhfrd19qkna8dknyn2wn7pckp393a-systemd-255.2/lib/systemd/systemd
/lib -> /nix/store/g1bh25srg69x4kha6zz4ljidy862k3yh-linux-6.7.6-modules-shrunk/lib
/sbin -> /nix/store/4l7x664wk1z0mdgqjsb4jns0h4g3h35z-initrd-bin-env/sbin
/tmp/.keep -> /nix/store/dbp9wf73qxwvgyy0271pw9y6pzsakn9b-initrd-.keep
building '/nix/store/1qx59gzxjz2i5y3sial933i8hicgy2ab-initrd-linux-6.7.6.drv'...
Warning: Couldn't satisfy dependency ld-linux-aarch64.so.1 for "/nix/store/16q40h11sl487l8mmb5rrbbfhpi1xq85-glibc-2.38-44/lib/libc.so.6"
/bin -> /nix/store/4l7x664wk1z0mdgqjsb4jns0h4g3h35z-initrd-bin-env/bin
/etc/group -> /nix/store/gmslqds8mkq2i1sl6m88712kbf0fl2zb-initrd-group
/etc/initrd-release -> /nix/store/61cpgbikrwcp0w2wvy1cq0m3gp3254aa-initrd-release
/etc/kbd/keymaps -> /nix/store/65y57jsdqx2j8kg1vr6lyfvidchcx2mp-console-env/share/keymaps
/etc/modprobe.d/debian.conf -> /nix/store/kar9xgba1v1603hr181f8nrhpq80244y-kmod-debian-aliases.conf-30+20230601-2
/etc/modprobe.d/nixos.conf -> /nix/store/xlik242qnx6q12w4li22s3ckdiyv00wr-etc-modprobe.d-nixos.conf
/etc/modprobe.d/systemd.conf -> /nix/store/silmhfrd19qkna8dknyn2wn7pckp393a-systemd-255.2/lib/modprobe.d/systemd.conf
/etc/modprobe.d/ubuntu.conf -> /nix/store/z14dx0z5r43yc7k8mhlxww623ldhfdjr-initrd-kmod-blacklist-ubuntu
/etc/modules-load.d/nixos.conf -> /nix/store/q72nm4c0fn3pczpbpq9xy2fm85knjs2h-initrd-nixos.conf
/etc/os-release -> /nix/store/61cpgbikrwcp0w2wvy1cq0m3gp3254aa-initrd-release
/etc/passwd -> /nix/store/npqgkkb43qa4kka0n6pykpkls31ic8ng-initrd-passwd
/etc/shadow -> /nix/store/6yzjm38ynhckza10inkmhis9a7v9ar95-initrd-shadow
/etc/shells -> /nix/store/ap3kz01zik6dyhc7cacs55vl1xmqwqfd-initrd-shells
/etc/sysctl.d/nixos.conf -> /nix/store/zzxzpj0sd2any7l9v5dkyvhfzcbg189r-initrd-nixos.conf
/etc/systemd/journald.conf -> /nix/store/q2s53wp2i6is0qvv665n8iskjk11h9f7-initrd-journald.conf
/etc/systemd/network/40-eth1.link -> /nix/store/s491j84jq5qfz6bwqzj13sllmi170fz7-unit-40-eth1.link/40-eth1.link
/etc/systemd/system -> /nix/store/kr26a1c0ry4ih8mncdgiabpw8jwfsymy-initrd-units
/etc/systemd/system.conf -> /nix/store/yfsmpcfl88m8ivalch2yfd1fzhs4gf2k-initrd-system.conf
/etc/udev/rules.d -> /nix/store/xx926pq56ahhnxgfzq0bgm3msi6j73dl-initrd-udev-rules
/etc/vconsole.conf -> /nix/store/vkjrimj7qqfc9m6bpqjnvxq3f3gcsg2r-vconsole.conf
/init -> /nix/store/silmhfrd19qkna8dknyn2wn7pckp393a-systemd-255.2/lib/systemd/systemd
/lib -> /nix/store/g1bh25srg69x4kha6zz4ljidy862k3yh-linux-6.7.6-modules-shrunk/lib
/sbin -> /nix/store/4l7x664wk1z0mdgqjsb4jns0h4g3h35z-initrd-bin-env/sbin
/tmp/.keep -> /nix/store/dbp9wf73qxwvgyy0271pw9y6pzsakn9b-initrd-.keep
Warning: Couldn't satisfy dependency libsystemd-shared-255.so for "/nix/store/silmhfrd19qkna8dknyn2wn7pckp393a-systemd-255.2/lib/systemd/libsystemd-core-255.so"
Warning: Couldn't satisfy dependency libc.so.6 for "/nix/store/16q40h11sl487l8mmb5rrbbfhpi1xq85-glibc-2.38-44/lib/libm.so.6"
Warning: Couldn't satisfy dependency ld-linux-aarch64.so.1 for "/nix/store/16q40h11sl487l8mmb5rrbbfhpi1xq85-glibc-2.38-44/lib/libm.so.6"
Warning: Couldn't satisfy dependency ld-linux-aarch64.so.1 for "/nix/store/16q40h11sl487l8mmb5rrbbfhpi1xq85-glibc-2.38-44/lib/libc.so.6"
Warning: Couldn't satisfy dependency libc.so.6 for "/nix/store/16q40h11sl487l8mmb5rrbbfhpi1xq85-glibc-2.38-44/lib/libnss_files.so.2"
Warning: Couldn't satisfy dependency libc.so.6 for "/nix/store/16q40h11sl487l8mmb5rrbbfhpi1xq85-glibc-2.38-44/lib/libnss_files.so.2"
Warning: Couldn't satisfy dependency libc.so.6 for "/nix/store/16q40h11sl487l8mmb5rrbbfhpi1xq85-glibc-2.38-44/lib/libm.so.6"
Warning: Couldn't satisfy dependency ld-linux-aarch64.so.1 for "/nix/store/16q40h11sl487l8mmb5rrbbfhpi1xq85-glibc-2.38-44/lib/libm.so.6"
Warning: Couldn't satisfy dependency libsystemd-shared-255.so for "/nix/store/silmhfrd19qkna8dknyn2wn7pckp393a-systemd-255.2/lib/systemd/libsystemd-core-255.so"
Warning: Couldn't satisfy dependency ld-linux-aarch64.so.1 for "/nix/store/16q40h11sl487l8mmb5rrbbfhpi1xq85-glibc-2.38-44/lib/libc.so.6"
Warning: Couldn't satisfy dependency libsystemd-shared-255.so for "/nix/store/silmhfrd19qkna8dknyn2wn7pckp393a-systemd-255.2/lib/systemd/libsystemd-core-255.so"
Warning: Couldn't satisfy dependency libc.so.6 for "/nix/store/16q40h11sl487l8mmb5rrbbfhpi1xq85-glibc-2.38-44/lib/libm.so.6"
Warning: Couldn't satisfy dependency ld-linux-aarch64.so.1 for "/nix/store/16q40h11sl487l8mmb5rrbbfhpi1xq85-glibc-2.38-44/lib/libm.so.6"
Warning: Couldn't satisfy dependency ld-linux-aarch64.so.1 for "/nix/store/16q40h11sl487l8mmb5rrbbfhpi1xq85-glibc-2.38-44/lib/libc.so.6"
Warning: Couldn't satisfy dependency libc.so.6 for "/nix/store/16q40h11sl487l8mmb5rrbbfhpi1xq85-glibc-2.38-44/lib/libm.so.6"
Warning: Couldn't satisfy dependency ld-linux-aarch64.so.1 for "/nix/store/16q40h11sl487l8mmb5rrbbfhpi1xq85-glibc-2.38-44/lib/libm.so.6"
Warning: Couldn't satisfy dependency libc.so.6 for "/nix/store/16q40h11sl487l8mmb5rrbbfhpi1xq85-glibc-2.38-44/lib/libdl.so.2"
Warning: Couldn't satisfy dependency libc.so.6 for "/nix/store/16q40h11sl487l8mmb5rrbbfhpi1xq85-glibc-2.38-44/lib/libpthread.so.0"
Warning: Couldn't satisfy dependency libc.so.6 for "/nix/store/16q40h11sl487l8mmb5rrbbfhpi1xq85-glibc-2.38-44/lib/libdl.so.2"
Warning: Couldn't satisfy dependency libc.so.6 for "/nix/store/16q40h11sl487l8mmb5rrbbfhpi1xq85-glibc-2.38-44/lib/libpthread.so.0"
Warning: Couldn't satisfy dependency libc.so.6 for "/nix/store/16q40h11sl487l8mmb5rrbbfhpi1xq85-glibc-2.38-44/lib/librt.so.1"
Warning: Couldn't satisfy dependency ld-linux-aarch64.so.1 for "/nix/store/16q40h11sl487l8mmb5rrbbfhpi1xq85-glibc-2.38-44/lib/librt.so.1"
Warning: Couldn't satisfy dependency libc.so.6 for "/nix/store/16q40h11sl487l8mmb5rrbbfhpi1xq85-glibc-2.38-44/lib/librt.so.1"
Warning: Couldn't satisfy dependency ld-linux-aarch64.so.1 for "/nix/store/16q40h11sl487l8mmb5rrbbfhpi1xq85-glibc-2.38-44/lib/librt.so.1"
Warning: Couldn't satisfy dependency libc.so.6 for "/nix/store/s8mjjanq2mdspxqx79nbwpjnmn63hqgg-gcc-13.2.0-libgcc/lib/libgcc_s.so.1"
Warning: Couldn't satisfy dependency libc.so.6 for "/nix/store/s8mjjanq2mdspxqx79nbwpjnmn63hqgg-gcc-13.2.0-libgcc/lib/libgcc_s.so.1"
Warning: Couldn't satisfy dependency libc.so.6 for "/nix/store/16q40h11sl487l8mmb5rrbbfhpi1xq85-glibc-2.38-44/lib/libdl.so.2"
Warning: Couldn't satisfy dependency libc.so.6 for "/nix/store/16q40h11sl487l8mmb5rrbbfhpi1xq85-glibc-2.38-44/lib/libpthread.so.0"
Warning: Couldn't satisfy dependency libc.so.6 for "/nix/store/16q40h11sl487l8mmb5rrbbfhpi1xq85-glibc-2.38-44/lib/librt.so.1"
Warning: Couldn't satisfy dependency ld-linux-aarch64.so.1 for "/nix/store/16q40h11sl487l8mmb5rrbbfhpi1xq85-glibc-2.38-44/lib/librt.so.1"
Warning: Couldn't satisfy dependency libc.so.6 for "/nix/store/16q40h11sl487l8mmb5rrbbfhpi1xq85-glibc-2.38-44/lib/libdl.so.2"
Warning: Couldn't satisfy dependency libc.so.6 for "/nix/store/16q40h11sl487l8mmb5rrbbfhpi1xq85-glibc-2.38-44/lib/libpthread.so.0"
Warning: Couldn't satisfy dependency libc.so.6 for "/nix/store/x429qgahwi0czf44bzln46v153p5mkml-libidn2-2.3.7/lib/libidn2.so.0.4.0"
Warning: Couldn't satisfy dependency ld-linux-aarch64.so.1 for "/nix/store/x429qgahwi0czf44bzln46v153p5mkml-libidn2-2.3.7/lib/libidn2.so.0.4.0"
Warning: Couldn't satisfy dependency libc.so.6 for "/nix/store/s8mjjanq2mdspxqx79nbwpjnmn63hqgg-gcc-13.2.0-libgcc/lib/libgcc_s.so.1"
Warning: Couldn't satisfy dependency libc.so.6 for "/nix/store/16q40h11sl487l8mmb5rrbbfhpi1xq85-glibc-2.38-44/lib/librt.so.1"
Warning: Couldn't satisfy dependency ld-linux-aarch64.so.1 for "/nix/store/16q40h11sl487l8mmb5rrbbfhpi1xq85-glibc-2.38-44/lib/librt.so.1"
Warning: Couldn't satisfy dependency libc.so.6 for "/nix/store/x429qgahwi0czf44bzln46v153p5mkml-libidn2-2.3.7/lib/libidn2.so.0.4.0"
Warning: Couldn't satisfy dependency ld-linux-aarch64.so.1 for "/nix/store/x429qgahwi0czf44bzln46v153p5mkml-libidn2-2.3.7/lib/libidn2.so.0.4.0"
Warning: Couldn't satisfy dependency libc.so.6 for "/nix/store/16q40h11sl487l8mmb5rrbbfhpi1xq85-glibc-2.38-44/lib/libresolv.so.2"
Warning: Couldn't satisfy dependency ld-linux-aarch64.so.1 for "/nix/store/16q40h11sl487l8mmb5rrbbfhpi1xq85-glibc-2.38-44/lib/libresolv.so.2"
Warning: Couldn't satisfy dependency libc.so.6 for "/nix/store/7w2972cxah5pkaw97qz0clv877h4i5bj-libunistring-1.1/lib/libunistring.so.5.0.0"
Warning: Couldn't satisfy dependency ld-linux-aarch64.so.1 for "/nix/store/7w2972cxah5pkaw97qz0clv877h4i5bj-libunistring-1.1/lib/libunistring.so.5.0.0"
Warning: Couldn't satisfy dependency libc.so.6 for "/nix/store/s8mjjanq2mdspxqx79nbwpjnmn63hqgg-gcc-13.2.0-libgcc/lib/libgcc_s.so.1"
Warning: Couldn't satisfy dependency libc.so.6 for "/nix/store/16q40h11sl487l8mmb5rrbbfhpi1xq85-glibc-2.38-44/lib/libresolv.so.2"
Warning: Couldn't satisfy dependency ld-linux-aarch64.so.1 for "/nix/store/16q40h11sl487l8mmb5rrbbfhpi1xq85-glibc-2.38-44/lib/libresolv.so.2"
Warning: Couldn't satisfy dependency libc.so.6 for "/nix/store/7w2972cxah5pkaw97qz0clv877h4i5bj-libunistring-1.1/lib/libunistring.so.5.0.0"
Warning: Couldn't satisfy dependency ld-linux-aarch64.so.1 for "/nix/store/7w2972cxah5pkaw97qz0clv877h4i5bj-libunistring-1.1/lib/libunistring.so.5.0.0"
Warning: Couldn't satisfy dependency libc.so.6 for "/nix/store/x429qgahwi0czf44bzln46v153p5mkml-libidn2-2.3.7/lib/libidn2.so.0.4.0"
Warning: Couldn't satisfy dependency ld-linux-aarch64.so.1 for "/nix/store/x429qgahwi0czf44bzln46v153p5mkml-libidn2-2.3.7/lib/libidn2.so.0.4.0"
Warning: Couldn't satisfy dependency libc.so.6 for "/nix/store/16q40h11sl487l8mmb5rrbbfhpi1xq85-glibc-2.38-44/lib/libresolv.so.2"
Warning: Couldn't satisfy dependency ld-linux-aarch64.so.1 for "/nix/store/16q40h11sl487l8mmb5rrbbfhpi1xq85-glibc-2.38-44/lib/libresolv.so.2"
Warning: Couldn't satisfy dependency libc.so.6 for "/nix/store/7w2972cxah5pkaw97qz0clv877h4i5bj-libunistring-1.1/lib/libunistring.so.5.0.0"
Warning: Couldn't satisfy dependency ld-linux-aarch64.so.1 for "/nix/store/7w2972cxah5pkaw97qz0clv877h4i5bj-libunistring-1.1/lib/libunistring.so.5.0.0"
Warning: Couldn't satisfy dependency libc.so.6 for "/nix/store/x429qgahwi0czf44bzln46v153p5mkml-libidn2-2.3.7/lib/libidn2.so.0.4.0"
Warning: Couldn't satisfy dependency ld-linux-aarch64.so.1 for "/nix/store/x429qgahwi0czf44bzln46v153p5mkml-libidn2-2.3.7/lib/libidn2.so.0.4.0"
Warning: Couldn't satisfy dependency libc.so.6 for "/nix/store/16q40h11sl487l8mmb5rrbbfhpi1xq85-glibc-2.38-44/lib/libresolv.so.2"
Warning: Couldn't satisfy dependency ld-linux-aarch64.so.1 for "/nix/store/16q40h11sl487l8mmb5rrbbfhpi1xq85-glibc-2.38-44/lib/libresolv.so.2"
Warning: Couldn't satisfy dependency libc.so.6 for "/nix/store/7w2972cxah5pkaw97qz0clv877h4i5bj-libunistring-1.1/lib/libunistring.so.5.0.0"
Warning: Couldn't satisfy dependency ld-linux-aarch64.so.1 for "/nix/store/7w2972cxah5pkaw97qz0clv877h4i5bj-libunistring-1.1/lib/libunistring.so.5.0.0"
building '/nix/store/13ww9ilp66hz5v3alspvl71hd1hss0wy-boot.json.drv'...
building '/nix/store/0i0llncj9f93945n7yb1bp0gsgd3ibln-boot.json.drv'...
building '/nix/store/ianlc5r67a2vfyz47cyx34h7c2bhf7vr-nixos-system-machine-24.05pre-git.drv'...
building '/nix/store/zw7v3rjaz6xvvm4gpd344zny5z7d02s0-boot.json.drv'...
building '/nix/store/lcrij7skfnxbh9042c3zj67jnqxsfnj1-boot.json.drv'...
building '/nix/store/3c25jj01h8krhxxssfz34ydrpmm3k8n3-nixos-system-machine-24.05pre-git.drv'...
building '/nix/store/qnaxdgv1cjvscxcvll0ipacymma257ws-nixos-system-machine-24.05pre-git.drv'...
building '/nix/store/ii79yn8vmgjb399blmpq5dq0hghzhm0f-closure-info.drv'...
building '/nix/store/89l9fdy2dja8q4z8jv92gy95d7pfn1sf-nixos-system-machine-24.05pre-git.drv'...
structuredAttrs is enabled
building '/nix/store/pmwdr13vcmxbjnpamhiyn3qcyyhqgclx-run-nixos-vm.drv'...
building '/nix/store/x446p1jj7k5330lj3rvh11vji46b0f5p-nixos-vm.drv'...
building '/nix/store/bky3ncl5zd0kjz9hkzqnymgblkh8jn4h-closure-info.drv'...
building '/nix/store/4ykf9xlbghhq9vy5kmdxzrgcn01lh2cp-nixos-test-driver-activation-etc-overlay-mutable.drv'...
structuredAttrs is enabled
building '/nix/store/2r53hryjsl064smprrv08bb2l02bg88f-run-nixos-vm.drv'...
Running type check (enable/disable: config.skipTypeCheck)
See https://nixos.org/manual/nixos/stable/#test-opt-skipTypeCheck
building '/nix/store/9kg9hlyrry1crf9cqr3i718f6kx5kw94-nixos-vm.drv'...
building '/nix/store/jpf83b2d6dmrsqapwk2zayzm5wfq53lf-nixos-test-driver-activation-etc-overlay-immutable.drv'...
Running type check (enable/disable: config.skipTypeCheck)
See https://nixos.org/manual/nixos/stable/#test-opt-skipTypeCheck
Success: no issues found in 1 source file
start all VLans
(finished: start all VLans, in 0.00 seconds)
additionally exposed symbols:
    ,
    ,
    start_all, test_script, machines, vlans, driver, log, os, create_machine, subtest, run_tests, join_all, retry, serial_stdout_off, serial_stdout_on, polling_condition, Machine
Linting test script (enable/disable: config.skipLint)
See https://nixos.org/manual/nixos/stable/#test-opt-skipLint
building '/nix/store/842nx9x86hwbj3p0s9iwprhcwrz6qv3a-vm-test-run-activation-etc-overlay-mutable.drv'...
Success: no issues found in 1 source file
start all VLans
(finished: start all VLans, in 0.00 seconds)
additionally exposed symbols:
    ,
    ,
    start_all, test_script, machines, vlans, driver, log, os, create_machine, subtest, run_tests, join_all, retry, serial_stdout_off, serial_stdout_on, polling_condition, Machine
Linting test script (enable/disable: config.skipLint)
See https://nixos.org/manual/nixos/stable/#test-opt-skipLint
Machine state will be reset. To keep it, pass --keep-vm-state
start all VLans
start vlan
running vlan (pid 7; ctl /build/vde1.ctl)
(finished: start all VLans, in 0.00 seconds)
Test will time out and terminate in 3600 seconds
run the VM test script
additionally exposed symbols:
    machine,
    vlan1,
    start_all, test_script, machines, vlans, driver, log, os, create_machine, subtest, run_tests, join_all, retry, serial_stdout_off, serial_stdout_on, polling_condition, Machine
subtest: /etc is mounted as an overlay
machine: must succeed: findmnt --kernel --type overlay /etc
machine: waiting for the VM to finish booting
machine: starting vm
building '/nix/store/vgis2w6zpyzypzdvani9sgcgf5jn7snr-vm-test-run-activation-etc-overlay-immutable.drv'...
Machine state will be reset. To keep it, pass --keep-vm-state
start all VLans
start vlan
running vlan (pid 7; ctl /build/vde1.ctl)
(finished: start all VLans, in 0.00 seconds)
Test will time out and terminate in 3600 seconds
run the VM test script
additionally exposed symbols:
    machine,
    vlan1,
    start_all, test_script, machines, vlans, driver, log, os, create_machine, subtest, run_tests, join_all, retry, serial_stdout_off, serial_stdout_on, polling_condition, Machine
subtest: /etc is mounted as an overlay
machine: must succeed: findmnt --kernel --type overlay /etc
machine: waiting for the VM to finish booting
machine: starting vm
machine # Disk image do not exist, creating the virtualisation disk image...
machine # Formatting '/build/vm-state-machine/tmp.5AiUCSBBwh', fmt=raw size=1073741824
machine # mke2fs 1.47.0 (5-Feb-2023)
machine # Discarding device blocks:      0/262144             done
machine # Creating filesystem with 262144 4k blocks and 65536 inodes
machine # Filesystem UUID: 08a7b77f-1608-4d64-8bc6-8cb44306138b
machine # Superblock backups stored on blocks:
machine #       32768, 98304, 163840, 229376
machine # 
machine # Allocating group tables: 0/8   done
machine # Writing inode tables: 0/8   done
machine # Creating journal (8192 blocks): done
machine # Writing superblocks and filesystem accounting information: 0/8   done
machine # 
machine # Virtualisation disk image created.
machine: QEMU running (pid 9)
machine # Disk image do not exist, creating the virtualisation disk image...
machine: QEMU running (pid 9)
machine # Formatting '/build/vm-state-machine/tmp.Y2ALxQhRZY', fmt=raw size=1073741824
machine # mke2fs 1.47.0 (5-Feb-2023)
machine # Discarding device blocks:      0/262144             done
machine # Creating filesystem with 262144 4k blocks and 65536 inodes
machine # Filesystem UUID: 3012d2de-9e1f-492d-a125-df9f9806454b
machine # Superblock backups stored on blocks:
machine #       32768, 98304, 163840, 229376
machine # 
machine # Allocating group tables: 0/8   done
machine # Writing inode tables: 0/8   done
machine # Creating journal (8192 blocks): done
machine # Writing superblocks and filesystem accounting information: 0/8   done
machine # 
machine # Virtualisation disk image created.
machine # [    0.000000] Booting Linux on physical CPU 0x0000000000 [0x413fd0c1]
machine # [    0.000000] Linux version 6.7.6 (nixbld@localhost) (gcc (GCC) 13.2.0, GNU ld (GNU Binutils) 2.40) #1-NixOS SMP Fri Feb 23 08:51:59 UTC 2024
machine # [    0.000000] KASLR enabled
machine # [    0.000000] random: crng init done
machine # [    0.000000] Machine model: linux,dummy-virt
machine # [    0.000000] efi: UEFI not found.
machine # [    0.000000] NUMA: No NUMA configuration found
machine # [    0.000000] NUMA: Faking a node at [mem 0x0000000040000000-0x000000007fffffff]
machine # [    0.000000] NUMA: NODE_DATA [mem 0x7fdf88c0-0x7fdfbfff]
machine # [    0.000000] Zone ranges:
machine # [    0.000000]   DMA      [mem 0x0000000040000000-0x000000007fffffff]
machine # [    0.000000]   DMA32    empty
machine # [    0.000000]   Normal   empty
machine # [    0.000000]   Device   empty
machine # [    0.000000] Movable zone start for each node
machine # [    0.000000] Early memory node ranges
machine # [    0.000000]   node   0: [mem 0x0000000040000000-0x000000007fffffff]
machine # [    0.000000] Initmem setup node 0 [mem 0x0000000040000000-0x000000007fffffff]
machine # [    0.000000] cma: Reserved 32 MiB at 0x000000007cc00000 on node -1
machine # [    0.000000] psci: probing for conduit method from DT.
machine # [    0.000000] psci: PSCIv1.0 detected in firmware.
machine # [    0.000000] psci: Using standard PSCI v0.2 function IDs
machine # [    0.000000] psci: Trusted OS migration not required
machine # [    0.000000] psci: SMC Calling Convention v1.1
machine # [    0.000000] smccc: KVM: hypervisor services detected (0x00000000 0x00000000 0x00000000 0x00000003)
machine # [    0.000000] percpu: Embedded 53 pages/cpu s90408 r8192 d118488 u217088
machine # [    0.000000] Detected PIPT I-cache on CPU0
machine # [    0.000000] CPU features: detected: GIC system register CPU interface
machine # [    0.000000] CPU features: detected: Spectre-v4
machine # [    0.000000] CPU features: detected: Spectre-BHB
machine # [    0.000000] CPU features: kernel page table isolation forced ON by KASLR
machine # [    0.000000] CPU features: detected: Kernel page table isolation (KPTI)
machine # [    0.000000] CPU features: detected: ARM erratum 1418040
machine # [    0.000000] alternatives: applying boot alternatives
machine # [    0.000000] Kernel command line: console=ttyAMA0 panic=1 boot.panic_on_fail clock=acpi_pm loglevel=7 net.ifnames=0 init=/nix/store/r1bq4zv4jpiyb8l5ygq1jyyj514rdi4c-nixos-system-machine-24.05pre-git/init regInfo=/nix/store/81ryw36q97d3jf3l3jwslmdnb5c4jc7b-closure-info/registration console=ttyAMA0
machine # [    0.000000] clocksource: clock= boot option is deprecated - use clocksource=xyz
machine # [    0.000000] Unknown kernel command line parameters "regInfo=/nix/store/81ryw36q97d3jf3l3jwslmdnb5c4jc7b-closure-info/registration", will be passed to user space.
machine # [    0.000000] Dentry cache hash table entries: 131072 (order: 8, 1048576 bytes, linear)
machine # [    0.000000] Inode-cache hash table entries: 65536 (order: 7, 524288 bytes, linear)
machine # [    0.000000] Fallback order for Node 0: 0
machine # [    0.000000] Built 1 zonelists, mobility grouping on.  Total pages: 258048
machine # [    0.000000] Policy zone: DMA
machine # [    0.000000] mem auto-init: stack:all(zero), heap alloc:off, heap free:off
machine # [    0.000000] software IO TLB: SWIOTLB bounce buffer size adjusted to 1MB
machine # [    0.000000] software IO TLB: area num 1.
machine # [    0.000000] software IO TLB: mapped [mem 0x000000007cb00000-0x000000007cc00000] (1MB)
machine # [    0.000000] Memory: 913716K/1048576K available (22016K kernel code, 6038K rwdata, 20996K rodata, 14144K init, 739K bss, 102092K reserved, 32768K cma-reserved)
machine # [    0.000000] SLUB: HWalign=64, Order=0-3, MinObjects=0, CPUs=1, Nodes=1
machine # [    0.000000] ftrace: allocating 70740 entries in 277 pages
machine # [    0.000000] ftrace: allocated 277 pages with 4 groups
machine # [    0.000000] trace event string verifier disabled
machine # [    0.000000] rcu: Hierarchical RCU implementation.
machine # [    0.000000] rcu:   RCU event tracing is enabled.
machine # [    0.000000] rcu:   RCU restricting CPUs from NR_CPUS=384 to nr_cpu_ids=1.
machine # [    0.000000]        Rude variant of Tasks RCU enabled.
machine # [    0.000000]        Tracing variant of Tasks RCU enabled.
machine # [    0.000000] rcu: RCU calculated value of scheduler-enlistment delay is 25 jiffies.
machine # [    0.000000] rcu: Adjusting geometry for rcu_fanout_leaf=16, nr_cpu_ids=1
machine # [    0.000000] NR_IRQS: 64, nr_irqs: 64, preallocated irqs: 0
machine # [    0.000000] GICv3: 256 SPIs implemented
machine # [    0.000000] GICv3: 0 Extended SPIs implemented
machine # [    0.000000] Root IRQ handler: gic_handle_irq
machine # [    0.000000] GICv3: GICv3 features: 16 PPIs
machine # [    0.000000] GICv3: CPU0: found redistributor 0 region 0:0x00000000080a0000
machine # [    0.000000] ITS [mem 0x08080000-0x0809ffff]
machine # [    0.000000] ITS@0x0000000008080000: allocated 8192 Devices @44680000 (indirect, esz 8, psz 64K, shr 1)
machine # [    0.000000] ITS@0x0000000008080000: allocated 8192 Interrupt Collections @44690000 (flat, esz 8, psz 64K, shr 1)
machine # [    0.000000] GICv3: using LPI property table @0x00000000446a0000
machine # [    0.000000] GICv3: CPU0: using allocated LPI pending table @0x00000000446b0000
machine # [    0.000000] rcu: srcu_init: Setting srcu_struct sizes based on contention.
machine # [    0.000000] arch_timer: Enabling local workaround for ARM erratum 1418040
machine # [    0.000000] arch_timer: cp15 timer(s) running at 25.00MHz (virt).
machine # [    0.000000] clocksource: arch_sys_counter: mask: 0xffffffffffffff max_cycles: 0x5c40939b5, max_idle_ns: 440795202646 ns
machine # [    0.000000] sched_clock: 56 bits at 25MHz, resolution 40ns, wraps every 4398046511100ns
machine # [    0.000028] arm-pv: using stolen time PV
machine # [    0.000159] Console: colour dummy device 80x25
machine # [    0.000191] Calibrating delay loop (skipped), value calculated using timer frequency.. 50.00 BogoMIPS (lpj=100000)
machine # [    0.000194] pid_max: default: 32768 minimum: 301
machine # [    0.000240] LSM: initializing lsm=capability,landlock,yama,bpf,integrity
machine # [    0.000277] landlock: Up and running.
machine # [    0.000278] Yama: becoming mindful.
machine # [    0.000284] LSM support for eBPF active
machine # [    0.002299] Mount-cache hash table entries: 2048 (order: 2, 16384 bytes, linear)
machine # [    0.002302] Mountpoint-cache hash table entries: 2048 (order: 2, 16384 bytes, linear)
machine # [    0.002632] cacheinfo: Unable to detect cache hierarchy for CPU 0
machine # [    0.002799] RCU Tasks Rude: Setting shift to 0 and lim to 1 rcu_task_cb_adjust=1.
machine # [    0.002812] RCU Tasks Trace: Setting shift to 0 and lim to 1 rcu_task_cb_adjust=1.
machine # [    0.002866] rcu: Hierarchical SRCU implementation.
machine # [    0.002867] rcu:   Max phase no-delay instances is 1000.
machine # [    0.003505] Platform MSI: its@8080000 domain created
machine # [    0.003514] PCI/MSI: /intc@8000000/its@8080000 domain created
machine # [    0.003521] fsl-mc MSI: its@8080000 domain created
machine # [    0.003616] EFI services will not be available.
machine # [    0.003641] smp: Bringing up secondary CPUs ...
machine # [    0.003649] smp: Brought up 1 node, 1 CPU
machine # [    0.000000] Booting Linux on physical CPU 0x0000000000 [0x413fd0c1]
machine # [    0.003651] SMP: Total of 1 processors activated.
machine # [    0.003654] CPU features: detected: 32-bit EL0 Support
machine # [    0.000000] Linux version 6.7.6 (nixbld@localhost) (gcc (GCC) 13.2.0, GNU ld (GNU Binutils) 2.40) #1-NixOS SMP Fri Feb 23 08:51:59 UTC 2024
machine # [    0.000000] KASLR enabled
machine # [    0.003656] CPU features: detected: Data cache clean to the PoU not required for I/D coherence
machine # [    0.000000] random: crng init done
machine # [    0.000000] Machine model: linux,dummy-virt
machine # [    0.003657] CPU features: detected: Common not Private translations
machine # [    0.000000] efi: UEFI not found.
machine # [    0.003658] CPU features: detected: CRC32 instructions
machine # [    0.000000] NUMA: No NUMA configuration found
machine # [    0.003660] CPU features: detected: Enhanced Virtualization Traps
machine # [    0.000000] NUMA: Faking a node at [mem 0x0000000040000000-0x000000007fffffff]
machine # [    0.003662] CPU features: detected: RCpc load-acquire (LDAPR)
machine # [    0.000000] NUMA: NODE_DATA [mem 0x7fdf88c0-0x7fdfbfff]
machine # [    0.000000] Zone ranges:
machine # [    0.003663] CPU features: detected: LSE atomic instructions
machine # [    0.000000]   DMA      [mem 0x0000000040000000-0x000000007fffffff]
machine # [    0.003665] CPU features: detected: Privileged Access Never
machine # [    0.000000]   DMA32    empty
machine # [    0.000000]   Normal   empty
machine # [    0.003666] CPU features: detected: RAS Extension Support
machine # [    0.000000]   Device   empty
machine # [    0.000000] Movable zone start for each node
machine # [    0.003673] CPU features: detected: Speculative Store Bypassing Safe (SSBS)
machine # [    0.000000] Early memory node ranges
machine # [    0.003698] CPU features: detected: Hardware dirty bit management on CPU0
machine # [    0.000000]   node   0: [mem 0x0000000040000000-0x000000007fffffff]
machine # [    0.003700] CPU: All CPU(s) started at EL1
machine # [    0.000000] Initmem setup node 0 [mem 0x0000000040000000-0x000000007fffffff]
machine # [    0.003704] alternatives: applying system-wide alternatives
machine # [    0.006903] devtmpfs: initialized
machine # [    0.000000] cma: Reserved 32 MiB at 0x000000007cc00000 on node -1
machine # [    0.000000] psci: probing for conduit method from DT.
machine # [    0.000000] psci: PSCIv1.0 detected in firmware.
machine # [    0.007508] clocksource: jiffies: mask: 0xffffffff max_cycles: 0xffffffff, max_idle_ns: 7645041785100000 ns
machine # [    0.000000] psci: Using standard PSCI v0.2 function IDs
machine # [    0.007513] futex hash table entries: 256 (order: 2, 16384 bytes, linear)
machine # [    0.000000] psci: Trusted OS migration not required
machine # [    0.007696] pinctrl core: initialized pinctrl subsystem
machine # [    0.000000] psci: SMC Calling Convention v1.1
machine # [    0.007937] DMI not present or invalid.
machine # [    0.008158] NET: Registered PF_NETLINK/PF_ROUTE protocol family
machine # [    0.000000] smccc: KVM: hypervisor services detected (0x00000000 0x00000000 0x00000000 0x00000003)
machine # [    0.000000] percpu: Embedded 53 pages/cpu s90408 r8192 d118488 u217088
machine # [    0.008930] DMA: preallocated 128 KiB GFP_KERNEL pool for atomic allocations
machine # [    0.000000] Detected PIPT I-cache on CPU0
machine # [    0.008959] DMA: preallocated 128 KiB GFP_KERNEL|GFP_DMA pool for atomic allocations
machine # [    0.000000] CPU features: detected: GIC system register CPU interface
machine # [    0.000000] CPU features: detected: Spectre-v4
machine # [    0.008982] DMA: preallocated 128 KiB GFP_KERNEL|GFP_DMA32 pool for atomic allocations
machine # [    0.000000] CPU features: detected: Spectre-BHB
machine # [    0.009010] audit: initializing netlink subsys (disabled)
machine # [    0.000000] CPU features: kernel page table isolation forced ON by KASLR
machine # [    0.009063] audit: type=2000 audit(0.004:1): state=initialized audit_enabled=0 res=1
machine # [    0.000000] CPU features: detected: Kernel page table isolation (KPTI)
machine # [    0.011295] thermal_sys: Registered thermal governor 'step_wise'
machine # [    0.000000] CPU features: detected: ARM erratum 1418040
machine # [    0.011297] thermal_sys: Registered thermal governor 'power_allocator'
machine # [    0.000000] alternatives: applying boot alternatives
machine # [    0.011311] cpuidle: using governor ladder
machine # [    0.011313] cpuidle: using governor menu
machine # [    0.011388] hw-breakpoint: found 6 breakpoint and 4 watchpoint registers.
machine # [    0.011403] ASID allocator initialised with 32768 entries
machine # [    0.011751] Serial: AMBA PL011 UART driver
machine # [    0.000000] Kernel command line: console=ttyAMA0 panic=1 boot.panic_on_fail clock=acpi_pm loglevel=7 net.ifnames=0 init=/nix/store/j2f93l94vajlzi2z8x83znb0iy23prry-nixos-system-machine-24.05pre-git/init regInfo=/nix/store/x2w3r3i3i883pszg36y59q8i6gg0g1i7-closure-info/registration console=ttyAMA0
machine # [    0.000000] clocksource: clock= boot option is deprecated - use clocksource=xyz
machine # [    0.013602] 9000000.pl011: ttyAMA0 at MMIO 0x9000000 (irq = 13, base_baud = 0) is a PL011 rev1
machine # [    0.013629] printk: legacy console [ttyAMA0] enabled
machine # [    0.000000] Unknown kernel command line parameters "regInfo=/nix/store/x2w3r3i3i883pszg36y59q8i6gg0g1i7-closure-info/registration", will be passed to user space.
machine # [    0.000000] Dentry cache hash table entries: 131072 (order: 8, 1048576 bytes, linear)
machine # [    0.064552] Modules: 2G module region forced by RANDOMIZE_MODULE_REGION_FULL
machine # [    0.000000] Inode-cache hash table entries: 65536 (order: 7, 524288 bytes, linear)
machine # [    0.065059] Modules: 0 pages in range for non-PLT usage
machine # [    0.000000] Fallback order for Node 0: 0
machine # [    0.000000] Built 1 zonelists, mobility grouping on.  Total pages: 258048
machine # [    0.000000] Policy zone: DMA
machine # [    0.000000] mem auto-init: stack:all(zero), heap alloc:off, heap free:off
machine # [    0.065060] Modules: 508256 pages in range for PLT usage
machine # [    0.000000] software IO TLB: SWIOTLB bounce buffer size adjusted to 1MB
machine # [    0.066252] HugeTLB: registered 1.00 GiB page size, pre-allocated 0 pages
machine # [    0.000000] software IO TLB: area num 1.
machine # [    0.000000] software IO TLB: mapped [mem 0x000000007cb00000-0x000000007cc00000] (1MB)
machine # [    0.067122] HugeTLB: 0 KiB vmemmap can be freed for a 1.00 GiB page
machine # [    0.067563] HugeTLB: registered 32.0 MiB page size, pre-allocated 0 pages
machine # [    0.000000] Memory: 913720K/1048576K available (22016K kernel code, 6038K rwdata, 20996K rodata, 14144K init, 739K bss, 102088K reserved, 32768K cma-reserved)
machine # [    0.068038] HugeTLB: 0 KiB vmemmap can be freed for a 32.0 MiB page
machine # [    0.000000] SLUB: HWalign=64, Order=0-3, MinObjects=0, CPUs=1, Nodes=1
machine # [    0.068478] HugeTLB: registered 2.00 MiB page size, pre-allocated 0 pages
machine # [    0.000000] ftrace: allocating 70740 entries in 277 pages
machine # [    0.000000] ftrace: allocated 277 pages with 4 groups
machine # [    0.068949] HugeTLB: 0 KiB vmemmap can be freed for a 2.00 MiB page
machine # [    0.000000] trace event string verifier disabled
machine # [    0.069391] HugeTLB: registered 64.0 KiB page size, pre-allocated 0 pages
machine # [    0.000000] rcu: Hierarchical RCU implementation.
machine # [    0.000000] rcu:   RCU event tracing is enabled.
machine # [    0.069877] HugeTLB: 0 KiB vmemmap can be freed for a 64.0 KiB page
machine # [    0.000000] rcu:   RCU restricting CPUs from NR_CPUS=384 to nr_cpu_ids=1.
machine # [    0.000000]        Rude variant of Tasks RCU enabled.
machine # [    0.000000]        Tracing variant of Tasks RCU enabled.
machine # [    0.000000] rcu: RCU calculated value of scheduler-enlistment delay is 25 jiffies.
machine # [    0.000000] rcu: Adjusting geometry for rcu_fanout_leaf=16, nr_cpu_ids=1
machine # [    0.000000] NR_IRQS: 64, nr_irqs: 64, preallocated irqs: 0
machine # [    0.000000] GICv3: 256 SPIs implemented
machine # [    0.000000] GICv3: 0 Extended SPIs implemented
machine # [    0.000000] Root IRQ handler: gic_handle_irq
machine # [    0.000000] GICv3: GICv3 features: 16 PPIs
machine # [    0.000000] GICv3: CPU0: found redistributor 0 region 0:0x00000000080a0000
machine # [    0.000000] ITS [mem 0x08080000-0x0809ffff]
machine # [    0.000000] ITS@0x0000000008080000: allocated 8192 Devices @44680000 (indirect, esz 8, psz 64K, shr 1)
machine # [    0.000000] ITS@0x0000000008080000: allocated 8192 Interrupt Collections @44690000 (flat, esz 8, psz 64K, shr 1)
machine # [    0.000000] GICv3: using LPI property table @0x00000000446a0000
machine # [    0.000000] GICv3: CPU0: using allocated LPI pending table @0x00000000446b0000
machine # [    0.000000] rcu: srcu_init: Setting srcu_struct sizes based on contention.
machine # [    0.000000] arch_timer: Enabling local workaround for ARM erratum 1418040
machine # [    0.000000] arch_timer: cp15 timer(s) running at 25.00MHz (virt).
machine # [    0.000000] clocksource: arch_sys_counter: mask: 0xffffffffffffff max_cycles: 0x5c40939b5, max_idle_ns: 440795202646 ns
machine # [    0.000000] sched_clock: 56 bits at 25MHz, resolution 40ns, wraps every 4398046511100ns
machine # [    0.000024] arm-pv: using stolen time PV
machine # [    0.078383] ACPI: Interpreter disabled.
machine # [    0.000161] Console: colour dummy device 80x25
machine # [    0.079030] iommu: Default domain type: Translated
machine # [    0.000194] Calibrating delay loop (skipped), value calculated using timer frequency.. 50.00 BogoMIPS (lpj=100000)
machine # [    0.079376] iommu: DMA domain TLB invalidation policy: strict mode
machine # [    0.000196] pid_max: default: 32768 minimum: 301
machine # [    0.079885] SCSI subsystem initialized
machine # [    0.000237] LSM: initializing lsm=capability,landlock,yama,bpf,integrity
machine # [    0.000268] landlock: Up and running.
machine # [    0.000269] Yama: becoming mindful.
machine # [    0.000274] LSM support for eBPF active
machine # [    0.002103] Mount-cache hash table entries: 2048 (order: 2, 16384 bytes, linear)
machine # [    0.002106] Mountpoint-cache hash table entries: 2048 (order: 2, 16384 bytes, linear)
machine # [    0.002402] cacheinfo: Unable to detect cache hierarchy for CPU 0
machine # [    0.002552] RCU Tasks Rude: Setting shift to 0 and lim to 1 rcu_task_cb_adjust=1.
machine # [    0.002564] RCU Tasks Trace: Setting shift to 0 and lim to 1 rcu_task_cb_adjust=1.
machine # [    0.002884] rcu: Hierarchical SRCU implementation.
machine # [    0.002885] rcu:   Max phase no-delay instances is 1000.
machine # [    0.003194] Platform MSI: its@8080000 domain created
machine # [    0.084260] usbcore: registered new interface driver usbfs
machine # [    0.003202] PCI/MSI: /intc@8000000/its@8080000 domain created
machine # [    0.084658] usbcore: registered new interface driver hub
machine # [    0.003209] fsl-mc MSI: its@8080000 domain created
machine # [    0.085038] usbcore: registered new device driver usb
machine # [    0.003300] EFI services will not be available.
machine # [    0.003322] smp: Bringing up secondary CPUs ...
machine # [    0.085553] pps_core: LinuxPPS API ver. 1 registered
machine # [    0.003330] smp: Brought up 1 node, 1 CPU
machine # [    0.003331] SMP: Total of 1 processors activated.
machine # [    0.085912] pps_core: Software ver. 5.3.6 - Copyright 2005-2007 Rodolfo Giometti <giometti@linux.it>
machine # [    0.003334] CPU features: detected: 32-bit EL0 Support
machine # [    0.003337] CPU features: detected: Data cache clean to the PoU not required for I/D coherence
machine # [    0.003338] CPU features: detected: Common not Private translations
machine # [    0.003339] CPU features: detected: CRC32 instructions
machine # [    0.003341] CPU features: detected: Enhanced Virtualization Traps
machine # [    0.003344] CPU features: detected: RCpc load-acquire (LDAPR)
machine # [    0.003345] CPU features: detected: LSE atomic instructions
machine # [    0.003346] CPU features: detected: Privileged Access Never
machine # [    0.003346] CPU features: detected: RAS Extension Support
machine # [    0.003351] CPU features: detected: Speculative Store Bypassing Safe (SSBS)
machine # [    0.090011] PTP clock support registered
machine # [    0.090325] EDAC MC: Ver: 3.0.0
machine # [    0.003372] CPU features: detected: Hardware dirty bit management on CPU0
machine # [    0.003374] CPU: All CPU(s) started at EL1
machine # [    0.090703] scmi_core: SCMI protocol bus registered
machine # [    0.003378] alternatives: applying system-wide alternatives
machine # [    0.005808] devtmpfs: initialized
machine # [    0.006399] clocksource: jiffies: mask: 0xffffffff max_cycles: 0xffffffff, max_idle_ns: 7645041785100000 ns
machine # [    0.006403] futex hash table entries: 256 (order: 2, 16384 bytes, linear)
machine # [    0.006565] pinctrl core: initialized pinctrl subsystem
machine # [    0.006793] DMI not present or invalid.
machine # [    0.007000] NET: Registered PF_NETLINK/PF_ROUTE protocol family
machine # [    0.007459] DMA: preallocated 128 KiB GFP_KERNEL pool for atomic allocations
machine # [    0.007483] DMA: preallocated 128 KiB GFP_KERNEL|GFP_DMA pool for atomic allocations
machine # [    0.094723] FPGA manager framework
machine # [    0.095009] Advanced Linux Sound Architecture Driver Initialized.
machine # [    0.095983] vgaarb: loaded
machine # [    0.007507] DMA: preallocated 128 KiB GFP_KERNEL|GFP_DMA32 pool for atomic allocations
machine # [    0.007531] audit: initializing netlink subsys (disabled)
machine # [    0.009623] audit: type=2000 audit(0.004:1): state=initialized audit_enabled=0 res=1
machine # [    0.009724] thermal_sys: Registered thermal governor 'step_wise'
machine # [    0.009725] thermal_sys: Registered thermal governor 'power_allocator'
machine # [    0.009737] cpuidle: using governor ladder
machine # [    0.096338] clocksource: Switched to clocksource arch_sys_counter
machine # [    0.009740] cpuidle: using governor menu
machine # [    0.096892] VFS: Disk quotas dquot_6.6.0
machine # [    0.009813] hw-breakpoint: found 6 breakpoint and 4 watchpoint registers.
machine # [    0.097161] VFS: Dquot-cache hash table entries: 512 (order 0, 4096 bytes)
machine # [    0.009827] ASID allocator initialised with 32768 entries
machine # [    0.097659] pnp: PnP ACPI: disabled
machine # [    0.010170] Serial: AMBA PL011 UART driver
machine # [    0.011944] 9000000.pl011: ttyAMA0 at MMIO 0x9000000 (irq = 13, base_baud = 0) is a PL011 rev1
machine # [    0.011970] printk: legacy console [ttyAMA0] enabled
machine # [    0.061286] Modules: 2G module region forced by RANDOMIZE_MODULE_REGION_FULL
machine # [    0.061695] Modules: 0 pages in range for non-PLT usage
machine # [    0.061698] Modules: 508256 pages in range for PLT usage
machine # [    0.063875] HugeTLB: registered 1.00 GiB page size, pre-allocated 0 pages
machine # [    0.102491] NET: Registered PF_INET protocol family
machine # [    0.064628] HugeTLB: 0 KiB vmemmap can be freed for a 1.00 GiB page
machine # [    0.102881] IP idents hash table entries: 16384 (order: 5, 131072 bytes, linear)
machine # [    0.065037] HugeTLB: registered 32.0 MiB page size, pre-allocated 0 pages
machine # [    0.065469] HugeTLB: 0 KiB vmemmap can be freed for a 32.0 MiB page
machine # [    0.065849] HugeTLB: registered 2.00 MiB page size, pre-allocated 0 pages
machine # [    0.103726] tcp_listen_portaddr_hash hash table entries: 512 (order: 1, 8192 bytes, linear)
machine # [    0.066289] HugeTLB: 0 KiB vmemmap can be freed for a 2.00 MiB page
machine # [    0.104302] Table-perturb hash table entries: 65536 (order: 6, 262144 bytes, linear)
machine # [    0.066710] HugeTLB: registered 64.0 KiB page size, pre-allocated 0 pages
machine # [    0.067133] HugeTLB: 0 KiB vmemmap can be freed for a 64.0 KiB page
machine # [    0.109042] TCP established hash table entries: 8192 (order: 4, 65536 bytes, linear)
machine # [    0.109843] TCP bind hash table entries: 8192 (order: 6, 262144 bytes, linear)
machine # [    0.072243] ACPI: Interpreter disabled.
machine # [    0.110370] TCP: Hash tables configured (established 8192 bind 8192)
machine # [    0.072856] iommu: Default domain type: Translated
machine # [    0.110837] MPTCP token hash table entries: 1024 (order: 2, 24576 bytes, linear)
machine # [    0.073177] iommu: DMA domain TLB invalidation policy: strict mode
machine # [    0.111351] UDP hash table entries: 512 (order: 2, 16384 bytes, linear)
machine # [    0.073662] SCSI subsystem initialized
machine # [    0.111812] UDP-Lite hash table entries: 512 (order: 2, 16384 bytes, linear)
machine # [    0.112309] NET: Registered PF_UNIX/PF_LOCAL protocol family
machine # [    0.077800] usbcore: registered new interface driver usbfs
machine # [    0.078155] usbcore: registered new interface driver hub
machine # [    0.078491] usbcore: registered new device driver usb
machine # [    0.078965] pps_core: LinuxPPS API ver. 1 registered
machine # [    0.079277] pps_core: Software ver. 5.3.6 - Copyright 2005-2007 Rodolfo Giometti <giometti@linux.it>
machine # [    0.117951] RPC: Registered named UNIX socket transport module.
machine # [    0.118342] RPC: Registered udp transport module.
machine # [    0.118631] RPC: Registered tcp transport module.
machine # [    0.118921] RPC: Registered tcp-with-tls transport module.
machine # [    0.119256] RPC: Registered tcp NFSv4.1 backchannel transport module.
machine # [    0.119664] NET: Registered PF_XDP protocol family
machine # [    0.119976] PCI: CLS 0 bytes, default 64
machine # [    0.120372] Trying to unpack rootfs image as initramfs...
machine # [    0.084746] PTP clock support registered
machine # [    0.085051] EDAC MC: Ver: 3.0.0
machine # [    0.085409] scmi_core: SCMI protocol bus registered
machine # [    0.085902] FPGA manager framework
machine # [    0.086181] Advanced Linux Sound Architecture Driver Initialized.
machine # [    0.124828] kvm [1]: HYP mode not available
machine # [    0.125481] Initialise system trusted keyrings
machine # [    0.087997] vgaarb: loaded
machine # [    0.088351] clocksource: Switched to clocksource arch_sys_counter
machine # [    0.089150] VFS: Disk quotas dquot_6.6.0
machine # [    0.089432] VFS: Dquot-cache hash table entries: 512 (order 0, 4096 bytes)
machine # [    0.089916] pnp: PnP ACPI: disabled
machine # [    0.128534] workingset: timestamp_bits=42 max_order=18 bucket_order=0
machine # [    0.128972] zbud: loaded
machine # [    0.129353] squashfs: version 4.0 (2009/01/31) Phillip Lougher
machine # [    0.129840] NFS: Registering the id_resolver key type
machine # [    0.130202] Key type id_resolver registered
machine # [    0.130451] Key type id_legacy registered
machine # [    0.130716] nfs4filelayout_init: NFSv4 File Layout Driver Registering...
machine # [    0.131128] nfs4flexfilelayout_init: NFSv4 Flexfile Layout Driver Registering...
machine # [    0.093541] NET: Registered PF_INET protocol family
machine # [    0.097422] IP idents hash table entries: 16384 (order: 5, 131072 bytes, linear)
machine # [    0.098143] tcp_listen_portaddr_hash hash table entries: 512 (order: 1, 8192 bytes, linear)
machine # [    0.098661] Table-perturb hash table entries: 65536 (order: 6, 262144 bytes, linear)
machine # [    0.099131] TCP established hash table entries: 8192 (order: 4, 65536 bytes, linear)
machine # [    0.099607] TCP bind hash table entries: 8192 (order: 6, 262144 bytes, linear)
machine # [    0.100122] TCP: Hash tables configured (established 8192 bind 8192)
machine # [    0.141354] 9p: Installing v9fs 9p2000 file system support
machine # [    0.104916] MPTCP token hash table entries: 1024 (order: 2, 24576 bytes, linear)
machine # [    0.105394] UDP hash table entries: 512 (order: 2, 16384 bytes, linear)
machine # [    0.105797] UDP-Lite hash table entries: 512 (order: 2, 16384 bytes, linear)
machine # [    0.106270] NET: Registered PF_UNIX/PF_LOCAL protocol family
machine # [    0.106744] RPC: Registered named UNIX socket transport module.
machine # [    0.107115] RPC: Registered udp transport module.
machine # [    0.107400] RPC: Registered tcp transport module.
machine # [    0.107687] RPC: Registered tcp-with-tls transport module.
machine # [    0.108023] RPC: Registered tcp NFSv4.1 backchannel transport module.
machine # [    0.112736] NET: Registered PF_XDP protocol family
machine # [    0.113042] PCI: CLS 0 bytes, default 64
machine # [    0.113385] Trying to unpack rootfs image as initramfs...
machine # [    0.116513] kvm [1]: HYP mode not available
machine # [    0.117140] Initialise system trusted keyrings
machine # [    0.120565] workingset: timestamp_bits=42 max_order=18 bucket_order=0
machine # [    0.121035] zbud: loaded
machine # [    0.125127] squashfs: version 4.0 (2009/01/31) Phillip Lougher
machine # [    0.125612] NFS: Registering the id_resolver key type
machine # [    0.125937] Key type id_resolver registered
machine # [    0.126193] Key type id_legacy registered
machine # [    0.126445] nfs4filelayout_init: NFSv4 File Layout Driver Registering...
machine # [    0.126858] nfs4flexfilelayout_init: NFSv4 Flexfile Layout Driver Registering...
machine # [    0.132550] 9p: Installing v9fs 9p2000 file system support
machine # [    0.176774] Key type asymmetric registered
machine # [    0.177079] Asymmetric key parser 'x509' registered
machine # [    0.177424] Block layer SCSI generic (bsg) driver version 0.4 loaded (major 245)
machine # [    0.180639] io scheduler mq-deadline registered
machine # [    0.180969] io scheduler kyber registered
machine # [    0.188569] pl061_gpio 9030000.pl061: PL061 GPIO chip registered
machine # [    0.189772] pci-host-generic 4010000000.pcie: host bridge /pcie@10000000 ranges:
machine # [    0.190302] pci-host-generic 4010000000.pcie:       IO 0x003eff0000..0x003effffff -> 0x0000000000
machine # [    0.190859] pci-host-generic 4010000000.pcie:      MEM 0x0010000000..0x003efeffff -> 0x0010000000
machine # [    0.191408] pci-host-generic 4010000000.pcie:      MEM 0x8000000000..0xffffffffff -> 0x8000000000
machine # [    0.191966] pci-host-generic 4010000000.pcie: Memory resource size exceeds max for 32 bits
machine # [    0.160723] Key type asymmetric registered
machine # [    0.161031] Asymmetric key parser 'x509' registered
machine # [    0.161362] Block layer SCSI generic (bsg) driver version 0.4 loaded (major 245)
machine # [    0.161886] io scheduler mq-deadline registered
machine # [    0.162170] io scheduler kyber registered
machine # [    0.200511] pci-host-generic 4010000000.pcie: ECAM at [mem 0x4010000000-0x401fffffff] for [bus 00-ff]
machine # [    0.201232] pci-host-generic 4010000000.pcie: PCI host bridge to bus 0000:00
machine # [    0.201688] pci_bus 0000:00: root bus resource [bus 00-ff]
machine # [    0.202056] pci_bus 0000:00: root bus resource [io  0x0000-0xffff]
machine # [    0.202448] pci_bus 0000:00: root bus resource [mem 0x10000000-0x3efeffff]
machine # [    0.202889] pci_bus 0000:00: root bus resource [mem 0x8000000000-0xffffffffff]
machine # [    0.203378] pci 0000:00:00.0: [1b36:0008] type 00 class 0x060000
machine # [    0.203960] pci 0000:00:01.0: [1af4:1000] type 00 class 0x020000
machine # [    0.204390] pci 0000:00:01.0: reg 0x10: [io  0x0000-0x001f]
machine # [    0.204751] pci 0000:00:01.0: reg 0x14: [mem 0x00000000-0x00000fff]
machine # [    0.205192] pci 0000:00:01.0: reg 0x20: [mem 0x00000000-0x00003fff 64bit pref]
machine # [    0.205657] pci 0000:00:01.0: reg 0x30: [mem 0x00000000-0x0003ffff pref]
machine # [    0.172445] pl061_gpio 9030000.pl061: PL061 GPIO chip registered
machine # [    0.173326] pci-host-generic 4010000000.pcie: host bridge /pcie@10000000 ranges:
machine # [    0.173811] pci-host-generic 4010000000.pcie:       IO 0x003eff0000..0x003effffff -> 0x0000000000
machine # [    0.174370] pci-host-generic 4010000000.pcie:      MEM 0x0010000000..0x003efeffff -> 0x0010000000
machine # [    0.174906] pci-host-generic 4010000000.pcie:      MEM 0x8000000000..0xffffffffff -> 0x8000000000
machine # [    0.175452] pci-host-generic 4010000000.pcie: Memory resource size exceeds max for 32 bits
machine # [    0.175966] pci-host-generic 4010000000.pcie: ECAM at [mem 0x4010000000-0x401fffffff] for [bus 00-ff]
machine # [    0.216813] pci 0000:00:02.0: [1af4:1005] type 00 class 0x00ff00
machine # [    0.217259] pci 0000:00:02.0: reg 0x10: [io  0x0000-0x001f]
machine # [    0.217626] pci 0000:00:02.0: reg 0x14: [mem 0x00000000-0x00000fff]
machine # [    0.218077] pci 0000:00:02.0: reg 0x20: [mem 0x00000000-0x00003fff 64bit pref]
machine # [    0.218741] pci 0000:00:03.0: [1af4:1009] type 00 class 0x000200
machine # [    0.219155] pci 0000:00:03.0: reg 0x10: [io  0x0000-0x003f]
machine # [    0.219523] pci 0000:00:03.0: reg 0x14: [mem 0x00000000-0x00000fff]
machine # [    0.219951] pci 0000:00:03.0: reg 0x20: [mem 0x00000000-0x00003fff 64bit pref]
machine # [    0.185838] pci-host-generic 4010000000.pcie: PCI host bridge to bus 0000:00
machine # [    0.186327] pci_bus 0000:00: root bus resource [bus 00-ff]
machine # [    0.186659] pci_bus 0000:00: root bus resource [io  0x0000-0xffff]
machine # [    0.187035] pci_bus 0000:00: root bus resource [mem 0x10000000-0x3efeffff]
machine # [    0.187453] pci_bus 0000:00: root bus resource [mem 0x8000000000-0xffffffffff]
machine # [    0.187918] pci 0000:00:00.0: [1b36:0008] type 00 class 0x060000
machine # [    0.229422] pci 0000:00:04.0: [1af4:1009] type 00 class 0x000200
machine # [    0.229872] pci 0000:00:04.0: reg 0x10: [io  0x0000-0x001f]
machine # [    0.230245] pci 0000:00:04.0: reg 0x14: [mem 0x00000000-0x00000fff]
machine # [    0.230684] pci 0000:00:04.0: reg 0x20: [mem 0x00000000-0x00003fff 64bit pref]
machine # [    0.231357] pci 0000:00:05.0: [1af4:1009] type 00 class 0x000200
machine # [    0.231768] pci 0000:00:05.0: reg 0x10: [io  0x0000-0x001f]
machine # [    0.232136] pci 0000:00:05.0: reg 0x14: [mem 0x00000000-0x00000fff]
machine # [    0.232611] pci 0000:00:05.0: reg 0x20: [mem 0x00000000-0x00003fff 64bit pref]
machine # [    0.197349] pci 0000:00:01.0: [1af4:1000] type 00 class 0x020000
machine # [    0.197779] pci 0000:00:01.0: reg 0x10: [io  0x0000-0x001f]
machine # [    0.198128] pci 0000:00:01.0: reg 0x14: [mem 0x00000000-0x00000fff]
machine # [    0.198557] pci 0000:00:01.0: reg 0x20: [mem 0x00000000-0x00003fff 64bit pref]
machine # [    0.199017] pci 0000:00:01.0: reg 0x30: [mem 0x00000000-0x0003ffff pref]
machine # [    0.199635] pci 0000:00:02.0: [1af4:1005] type 00 class 0x00ff00
machine # [    0.200038] pci 0000:00:02.0: reg 0x10: [io  0x0000-0x001f]
machine # [    0.200430] pci 0000:00:02.0: reg 0x14: [mem 0x00000000-0x00000fff]
machine # [    0.200851] pci 0000:00:02.0: reg 0x20: [mem 0x00000000-0x00003fff 64bit pref]
machine # [    0.240560] pci 0000:00:06.0: [1af4:1001] type 00 class 0x010000
machine # [    0.240999] pci 0000:00:06.0: reg 0x10: [io  0x0000-0x007f]
machine # [    0.241362] pci 0000:00:06.0: reg 0x14: [mem 0x00000000-0x00000fff]
machine # [    0.241804] pci 0000:00:06.0: reg 0x20: [mem 0x00000000-0x00003fff 64bit pref]
machine # [    0.242491] pci 0000:00:07.0: [1af4:1000] type 00 class 0x020000
machine # [    0.204560] pci 0000:00:03.0: [1af4:1009] type 00 class 0x000200
machine # [    0.242931] pci 0000:00:07.0: reg 0x10: [io  0x0000-0x001f]
machine # [    0.205008] pci 0000:00:03.0: reg 0x10: [io  0x0000-0x003f]
machine # [    0.243320] pci 0000:00:07.0: reg 0x14: [mem 0x00000000-0x00000fff]
machine # [    0.205389] pci 0000:00:03.0: reg 0x14: [mem 0x00000000-0x00000fff]
machine # [    0.243784] pci 0000:00:07.0: reg 0x20: [mem 0x00000000-0x00003fff 64bit pref]
machine # [    0.205850] pci 0000:00:03.0: reg 0x20: [mem 0x00000000-0x00003fff 64bit pref]
machine # [    0.244283] pci 0000:00:07.0: reg 0x30: [mem 0x00000000-0x0003ffff pref]
machine # [    0.206544] pci 0000:00:04.0: [1af4:1009] type 00 class 0x000200
machine # [    0.206974] pci 0000:00:04.0: reg 0x10: [io  0x0000-0x001f]
machine # [    0.207325] pci 0000:00:04.0: reg 0x14: [mem 0x00000000-0x00000fff]
machine # [    0.207747] pci 0000:00:04.0: reg 0x20: [mem 0x00000000-0x00003fff 64bit pref]
machine # [    0.216818] pci 0000:00:05.0: [1af4:1009] type 00 class 0x000200
machine # [    0.217246] pci 0000:00:05.0: reg 0x10: [io  0x0000-0x001f]
machine # [    0.217590] pci 0000:00:05.0: reg 0x14: [mem 0x00000000-0x00000fff]
machine # [    0.218005] pci 0000:00:05.0: reg 0x20: [mem 0x00000000-0x00003fff 64bit pref]
machine # [    0.256564] pci 0000:00:08.0: [1af4:1052] type 00 class 0x090000
machine # [    0.218699] pci 0000:00:06.0: [1af4:1001] type 00 class 0x010000
machine # [    0.219118] pci 0000:00:06.0: reg 0x10: [io  0x0000-0x007f]
machine # [    0.257030] pci 0000:00:08.0: reg 0x14: [mem 0x00000000-0x00000fff]
machine # [    0.219488] pci 0000:00:06.0: reg 0x14: [mem 0x00000000-0x00000fff]
machine # [    0.257495] pci 0000:00:08.0: reg 0x20: [mem 0x00000000-0x00003fff 64bit pref]
machine # [    0.219930] pci 0000:00:06.0: reg 0x20: [mem 0x00000000-0x00003fff 64bit pref]
machine # [    0.258225] pci 0000:00:09.0: [1af4:1050] type 00 class 0x038000
machine # [    0.258659] pci 0000:00:09.0: reg 0x14: [mem 0x00000000-0x00000fff]
machine # [    0.259090] pci 0000:00:09.0: reg 0x20: [mem 0x00000000-0x00003fff 64bit pref]
machine # [    0.259723] pci 0000:00:0a.0: [8086:24cd] type 00 class 0x0c0320
machine # [    0.260132] pci 0000:00:0a.0: reg 0x10: [mem 0x00000000-0x00000fff]
machine # [    0.228723] pci 0000:00:07.0: [1af4:1000] type 00 class 0x020000
machine # [    0.229150] pci 0000:00:07.0: reg 0x10: [io  0x0000-0x001f]
machine # [    0.229498] pci 0000:00:07.0: reg 0x14: [mem 0x00000000-0x00000fff]
machine # [    0.229919] pci 0000:00:07.0: reg 0x20: [mem 0x00000000-0x00003fff 64bit pref]
machine # [    0.230367] pci 0000:00:07.0: reg 0x30: [mem 0x00000000-0x0003ffff pref]
machine # [    0.268573] pci 0000:00:0b.0: [1af4:1003] type 00 class 0x078000
machine # [    0.230987] pci 0000:00:08.0: [1af4:1052] type 00 class 0x090000
machine # [    0.269071] pci 0000:00:0b.0: reg 0x10: [io  0x0000-0x003f]
machine # [    0.269506] pci 0000:00:0b.0: reg 0x14: [mem 0x00000000-0x00000fff]
machine # [    0.231415] pci 0000:00:08.0: reg 0x14: [mem 0x00000000-0x00000fff]
machine # [    0.231859] pci 0000:00:08.0: reg 0x20: [mem 0x00000000-0x00003fff 64bit pref]
machine # [    0.269966] pci 0000:00:0b.0: reg 0x20: [mem 0x00000000-0x00003fff 64bit pref]
machine # [    0.270686] pci 0000:00:0c.0: [1af4:1005] type 00 class 0x00ff00
machine # [    0.271093] pci 0000:00:0c.0: reg 0x10: [io  0x0000-0x001f]
machine # [    0.271452] pci 0000:00:0c.0: reg 0x14: [mem 0x00000000-0x00000fff]
machine # [    0.271886] pci 0000:00:0c.0: reg 0x20: [mem 0x00000000-0x00003fff 64bit pref]
machine # [    0.240579] pci 0000:00:09.0: [1af4:1050] type 00 class 0x038000
machine # [    0.241012] pci 0000:00:09.0: reg 0x14: [mem 0x00000000-0x00000fff]
machine # [    0.241422] pci 0000:00:09.0: reg 0x20: [mem 0x00000000-0x00003fff 64bit pref]
machine # [    0.242045] pci 0000:00:0a.0: [8086:24cd] type 00 class 0x0c0320
machine # [    0.242436] pci 0000:00:0a.0: reg 0x10: [mem 0x00000000-0x00000fff]
machine # [    0.242975] pci 0000:00:0b.0: [1af4:1003] type 00 class 0x078000
machine # [    0.280722] pci 0000:00:01.0: BAR 6: assigned [mem 0x10000000-0x1003ffff pref]
machine # [    0.281229] pci 0000:00:07.0: BAR 6: assigned [mem 0x10040000-0x1007ffff pref]
machine # [    0.243432] pci 0000:00:0b.0: reg 0x10: [io  0x0000-0x003f]
machine # [    0.243860] pci 0000:00:0b.0: reg 0x14: [mem 0x00000000-0x00000fff]
machine # [    0.281669] pci 0000:00:01.0: BAR 4: assigned [mem 0x8000000000-0x8000003fff 64bit pref]
machine # [    0.244316] pci 0000:00:0b.0: reg 0x20: [mem 0x00000000-0x00003fff 64bit pref]
machine # [    0.282254] pci 0000:00:02.0: BAR 4: assigned [mem 0x8000004000-0x8000007fff 64bit pref]
machine # [    0.282832] pci 0000:00:03.0: BAR 4: assigned [mem 0x8000008000-0x800000bfff 64bit pref]
machine # [    0.283373] pci 0000:00:04.0: BAR 4: assigned [mem 0x800000c000-0x800000ffff 64bit pref]
machine # [    0.283911] pci 0000:00:05.0: BAR 4: assigned [mem 0x8000010000-0x8000013fff 64bit pref]
machine # [    0.284476] pci 0000:00:06.0: BAR 4: assigned [mem 0x8000014000-0x8000017fff 64bit pref]
machine # [    0.285013] pci 0000:00:07.0: BAR 4: assigned [mem 0x8000018000-0x800001bfff 64bit pref]
machine # [    0.285554] pci 0000:00:08.0: BAR 4: assigned [mem 0x800001c000-0x800001ffff 64bit pref]
machine # [    0.286103] pci 0000:00:09.0: BAR 4: assigned [mem 0x8000020000-0x8000023fff 64bit pref]
machine # [    0.286643] pci 0000:00:0b.0: BAR 4: assigned [mem 0x8000024000-0x8000027fff 64bit pref]
machine # [    0.287215] pci 0000:00:0c.0: BAR 4: assigned [mem 0x8000028000-0x800002bfff 64bit pref]
machine # [    0.287997] pci 0000:00:01.0: BAR 1: assigned [mem 0x10080000-0x10080fff]
machine # [    0.288470] pci 0000:00:02.0: BAR 1: assigned [mem 0x10081000-0x10081fff]
machine # [    0.288917] pci 0000:00:03.0: BAR 1: assigned [mem 0x10082000-0x10082fff]
machine # [    0.289353] pci 0000:00:04.0: BAR 1: assigned [mem 0x10083000-0x10083fff]
machine # [    0.289797] pci 0000:00:05.0: BAR 1: assigned [mem 0x10084000-0x10084fff]
machine # [    0.290288] pci 0000:00:06.0: BAR 1: assigned [mem 0x10085000-0x10085fff]
machine # [    0.290729] pci 0000:00:07.0: BAR 1: assigned [mem 0x10086000-0x10086fff]
machine # [    0.291170] pci 0000:00:08.0: BAR 1: assigned [mem 0x10087000-0x10087fff]
machine # [    0.291607] pci 0000:00:09.0: BAR 1: assigned [mem 0x10088000-0x10088fff]
machine # [    0.292047] pci 0000:00:0a.0: BAR 0: assigned [mem 0x10089000-0x10089fff]
machine # [    0.292503] pci 0000:00:0b.0: BAR 1: assigned [mem 0x1008a000-0x1008afff]
machine # [    0.292945] pci 0000:00:0c.0: BAR 1: assigned [mem 0x1008b000-0x1008bfff]
machine # [    0.293384] pci 0000:00:06.0: BAR 0: assigned [io  0x1000-0x107f]
machine # [    0.293782] pci 0000:00:03.0: BAR 0: assigned [io  0x1080-0x10bf]
machine # [    0.294185] pci 0000:00:0b.0: BAR 0: assigned [io  0x10c0-0x10ff]
machine # [    0.256555] pci 0000:00:0c.0: [1af4:1005] type 00 class 0x00ff00
machine # [    0.294587] pci 0000:00:01.0: BAR 0: assigned [io  0x1100-0x111f]
machine # [    0.257003] pci 0000:00:0c.0: reg 0x10: [io  0x0000-0x001f]
machine # [    0.295003] pci 0000:00:02.0: BAR 0: assigned [io  0x1120-0x113f]
machine # [    0.257372] pci 0000:00:0c.0: reg 0x14: [mem 0x00000000-0x00000fff]
machine # [    0.295421] pci 0000:00:04.0: BAR 0: assigned [io  0x1140-0x115f]
machine # [    0.295841] pci 0000:00:05.0: BAR 0: assigned [io  0x1160-0x117f]
machine # [    0.257823] pci 0000:00:0c.0: reg 0x20: [mem 0x00000000-0x00003fff 64bit pref]
machine # [    0.296259] pci 0000:00:07.0: BAR 0: assigned [io  0x1180-0x119f]
machine # [    0.258586] pci 0000:00:01.0: BAR 6: assigned [mem 0x10000000-0x1003ffff pref]
machine # [    0.296699] pci 0000:00:0c.0: BAR 0: assigned [io  0x11a0-0x11bf]
machine # [    0.259078] pci 0000:00:07.0: BAR 6: assigned [mem 0x10040000-0x1007ffff pref]
machine # [    0.259518] pci 0000:00:01.0: BAR 4: assigned [mem 0x8000000000-0x8000003fff 64bit pref]
machine # [    0.260029] pci 0000:00:02.0: BAR 4: assigned [mem 0x8000004000-0x8000007fff 64bit pref]
machine # [    0.260583] pci 0000:00:03.0: BAR 4: assigned [mem 0x8000008000-0x800000bfff 64bit pref]
machine # [    0.261089] pci 0000:00:04.0: BAR 4: assigned [mem 0x800000c000-0x800000ffff 64bit pref]
machine # [    0.261599] pci 0000:00:05.0: BAR 4: assigned [mem 0x8000010000-0x8000013fff 64bit pref]
machine # [    0.262109] pci 0000:00:06.0: BAR 4: assigned [mem 0x8000014000-0x8000017fff 64bit pref]
machine # [    0.262613] pci 0000:00:07.0: BAR 4: assigned [mem 0x8000018000-0x800001bfff 64bit pref]
machine # [    0.263117] pci 0000:00:08.0: BAR 4: assigned [mem 0x800001c000-0x800001ffff 64bit pref]
machine # [    0.263626] pci 0000:00:09.0: BAR 4: assigned [mem 0x8000020000-0x8000023fff 64bit pref]
machine # [    0.264142] pci 0000:00:0b.0: BAR 4: assigned [mem 0x8000024000-0x8000027fff 64bit pref]
machine # [    0.264713] pci 0000:00:0c.0: BAR 4: assigned [mem 0x8000028000-0x800002bfff 64bit pref]
machine # [    0.265272] pci 0000:00:01.0: BAR 1: assigned [mem 0x10080000-0x10080fff]
machine # [    0.265683] pci 0000:00:02.0: BAR 1: assigned [mem 0x10081000-0x10081fff]
machine # [    0.266091] pci 0000:00:03.0: BAR 1: assigned [mem 0x10082000-0x10082fff]
machine # [    0.266500] pci 0000:00:04.0: BAR 1: assigned [mem 0x10083000-0x10083fff]
machine # [    0.266898] pci 0000:00:05.0: BAR 1: assigned [mem 0x10084000-0x10084fff]
machine # [    0.267315] pci 0000:00:06.0: BAR 1: assigned [mem 0x10085000-0x10085fff]
machine # [    0.267735] pci 0000:00:07.0: BAR 1: assigned [mem 0x10086000-0x10086fff]
machine # [    0.268159] pci 0000:00:08.0: BAR 1: assigned [mem 0x10087000-0x10087fff]
machine # [    0.268597] pci 0000:00:09.0: BAR 1: assigned [mem 0x10088000-0x10088fff]
machine # [    0.269016] pci 0000:00:0a.0: BAR 0: assigned [mem 0x10089000-0x10089fff]
machine # [    0.269432] pci 0000:00:0b.0: BAR 1: assigned [mem 0x1008a000-0x1008afff]
machine # [    0.269849] pci 0000:00:0c.0: BAR 1: assigned [mem 0x1008b000-0x1008bfff]
machine # [    0.270259] pci 0000:00:06.0: BAR 0: assigned [io  0x1000-0x107f]
machine # [    0.270634] pci 0000:00:03.0: BAR 0: assigned [io  0x1080-0x10bf]
machine # [    0.271009] pci 0000:00:0b.0: BAR 0: assigned [io  0x10c0-0x10ff]
machine # [    0.271379] pci 0000:00:01.0: BAR 0: assigned [io  0x1100-0x111f]
machine # [    0.271754] pci 0000:00:02.0: BAR 0: assigned [io  0x1120-0x113f]
machine # [    0.272133] pci 0000:00:04.0: BAR 0: assigned [io  0x1140-0x115f]
machine # [    0.272527] pci 0000:00:05.0: BAR 0: assigned [io  0x1160-0x117f]
machine # [    0.272900] pci 0000:00:07.0: BAR 0: assigned [io  0x1180-0x119f]
machine # [    0.273274] pci 0000:00:0c.0: BAR 0: assigned [io  0x11a0-0x11bf]
machine # [    0.332507] pci 0000:00:0a.0: enabling device (0000 -> 0002)
machine # [    0.336574] EINJ: ACPI disabled.
machine # [    0.308489] pci 0000:00:0a.0: enabling device (0000 -> 0002)
machine # [    0.348885] virtio-pci 0000:00:01.0: enabling device (0000 -> 0003)
machine # [    0.312452] EINJ: ACPI disabled.
machine # [    0.350641] virtio-pci 0000:00:02.0: enabling device (0000 -> 0003)
machine # [    0.352291] virtio-pci 0000:00:03.0: enabling device (0000 -> 0003)
machine # [    0.316289] virtio-pci 0000:00:01.0: enabling device (0000 -> 0003)
machine # [    0.325285] virtio-pci 0000:00:02.0: enabling device (0000 -> 0003)
machine # [    0.327052] virtio-pci 0000:00:03.0: enabling device (0000 -> 0003)
machine # [    0.365469] virtio-pci 0000:00:04.0: enabling device (0000 -> 0003)
machine # [    0.367372] virtio-pci 0000:00:05.0: enabling device (0000 -> 0003)
machine # [    0.337505] virtio-pci 0000:00:04.0: enabling device (0000 -> 0003)
machine # [    0.339668] virtio-pci 0000:00:05.0: enabling device (0000 -> 0003)
machine # [    0.377671] virtio-pci 0000:00:06.0: enabling device (0000 -> 0003)
machine # [    0.379381] virtio-pci 0000:00:07.0: enabling device (0000 -> 0003)
machine # [    0.349726] virtio-pci 0000:00:06.0: enabling device (0000 -> 0003)
machine # [    0.351419] virtio-pci 0000:00:07.0: enabling device (0000 -> 0003)
machine # [    0.389397] virtio-pci 0000:00:08.0: enabling device (0000 -> 0002)
machine # [    0.391073] virtio-pci 0000:00:09.0: enabling device (0000 -> 0002)
machine # [    0.361472] virtio-pci 0000:00:08.0: enabling device (0000 -> 0002)
machine # [    0.400567] virtio-pci 0000:00:0b.0: enabling device (0000 -> 0003)
machine # [    0.363152] virtio-pci 0000:00:09.0: enabling device (0000 -> 0002)
machine # [    0.402467] virtio-pci 0000:00:0c.0: enabling device (0000 -> 0003)
machine # [    0.373762] virtio-pci 0000:00:0b.0: enabling device (0000 -> 0003)
machine # [    0.413495] Serial: 8250/16550 driver, 4 ports, IRQ sharing enabled
machine # [    0.375745] virtio-pci 0000:00:0c.0: enabling device (0000 -> 0003)
machine # [    0.414741] msm_serial: driver initialized
machine # [    0.415091] SuperH (H)SCI(F) driver initialized
machine # [    0.415406] STM32 USART driver initialized
machine # [    0.393098] Serial: 8250/16550 driver, 4 ports, IRQ sharing enabled
machine # [    0.397149] msm_serial: driver initialized
machine # [    0.397527] SuperH (H)SCI(F) driver initialized
machine # [    0.397832] STM32 USART driver initialized
machine # [    0.460056] loop: module loaded
machine # [    0.460519] virtio_blk virtio5: 1/0/0 default/read/poll queues
machine # [    0.461350] virtio_blk virtio5: [vda] 2097152 512-byte logical blocks (1.07 GB/1.00 GiB)
machine # [    0.425415] loop: module loaded
machine # [    0.425781] virtio_blk virtio5: 1/0/0 default/read/poll queues
machine # [    0.426580] virtio_blk virtio5: [vda] 2097152 512-byte logical blocks (1.07 GB/1.00 GiB)
machine # [    0.468848] megasas: 07.727.03.00-rc1
machine # [    0.469445] physmap-flash 0.flash: physmap platform flash device: [mem 0x00000000-0x03ffffff]
machine # [    0.437742] megasas: 07.727.03.00-rc1
machine # [    0.438340] physmap-flash 0.flash: physmap platform flash device: [mem 0x00000000-0x03ffffff]
machine # [    0.477224] 0.flash: Found 2 x16 devices at 0x0 in 32-bit bank. Manufacturer ID 0x000000 Chip ID 0x000000
machine # [    0.477858] Intel/Sharp Extended Query Table at 0x0031
machine # [    0.480859] Using buffer write method
machine # [    0.484657] physmap-flash 0.flash: physmap platform flash device: [mem 0x04000000-0x07ffffff]
machine # [    0.449104] 0.flash: Found 2 x16 devices at 0x0 in 32-bit bank. Manufacturer ID 0x000000 Chip ID 0x000000
machine # [    0.449724] Intel/Sharp Extended Query Table at 0x0031
machine # [    0.487834] 0.flash: Found 2 x16 devices at 0x0 in 32-bit bank. Manufacturer ID 0x000000 Chip ID 0x000000
machine # [    0.452651] Using buffer write method
machine # [    0.492419] Intel/Sharp Extended Query Table at 0x0031
machine # [    0.495024] Using buffer write method
machine # [    0.495293] Concatenating MTD devices:
machine # [    0.495527] (0): "0.flash"
machine # [    0.495704] (1): "0.flash"
machine # [    0.495883] into device "0.flash"
machine # [    0.462662] physmap-flash 0.flash: physmap platform flash device: [mem 0x04000000-0x07ffffff]
machine # [    0.469385] 0.flash: Found 2 x16 devices at 0x0 in 32-bit bank. Manufacturer ID 0x000000 Chip ID 0x000000
machine # [    0.470009] Intel/Sharp Extended Query Table at 0x0031
machine # [    0.472395] Using buffer write method
machine # [    0.476527] Concatenating MTD devices:
machine # [    0.476802] (0): "0.flash"
machine # [    0.476966] (1): "0.flash"
machine # [    0.477134] into device "0.flash"
machine # [    0.536569] Freeing initrd memory: 15680K
machine # [    0.552903] tun: Universal TUN/TAP device driver, 1.6
machine # [    0.555364] thunder_xcv, ver 1.0
machine # [    0.555613] thunder_bgx, ver 1.0
machine # [    0.555820] nicpf, ver 1.0
machine # [    0.556207] hns3: Hisilicon Ethernet Network Driver for Hip08 Family - version
machine # [    0.556734] hns3: Copyright (c) 2017 Huawei Corporation.
machine # [    0.557108] hclge is initializing
machine # [    0.557342] e1000: Intel(R) PRO/1000 Network Driver
machine # [    0.557660] e1000: Copyright (c) 1999-2006 Intel Corporation.
machine # [    0.558052] e1000e: Intel(R) PRO/1000 Network Driver
machine # [    0.558370] e1000e: Copyright(c) 1999 - 2015 Intel Corporation.
machine # [    0.520779] Freeing initrd memory: 15676K
machine # [    0.558764] igb: Intel(R) Gigabit Ethernet Network Driver
machine # [    0.559125] igb: Copyright (c) 2007-2014 Intel Corporation.
machine # [    0.559492] igbvf: Intel(R) Gigabit Virtual Function Network Driver
machine # [    0.559900] igbvf: Copyright (c) 2009 - 2012 Intel Corporation.
machine # [    0.560454] sky2: driver version 1.30
machine # [    0.561555] ehci-pci 0000:00:0a.0: EHCI Host Controller
machine # [    0.561921] ehci-pci 0000:00:0a.0: new USB bus registered, assigned bus number 1
machine # [    0.562569] ehci-pci 0000:00:0a.0: irq 15, io mem 0x10089000
machine # [    0.563228] usbcore: registered new interface driver usb-storage
machine # [    0.564322] rtc-pl031 9010000.pl031: registered as rtc0
machine # [    0.564761] rtc-pl031 9010000.pl031: setting system clock to 2024-02-26T11:27:37 UTC (1708946857)
machine # [    0.565543] i2c_dev: i2c /dev entries driver
machine # [    0.567139] sdhci: Secure Digital Host Controller Interface driver
machine # [    0.567579] sdhci: Copyright(c) Pierre Ossman
machine # [    0.567974] Synopsys Designware Multimedia Card Interface Driver
machine # [    0.568587] sdhci-pltfm: SDHCI platform and OF driver helper
machine # [    0.569298] ledtrig-cpu: registered to indicate activity on CPUs
machine # [    0.570230] hid: raw HID events driver (C) Jiri Kosina
machine # [    0.570669] usbcore: registered new interface driver usbhid
machine # [    0.571027] usbhid: USB HID core driver
machine # [    0.571895] hw perfevents: enabled with armv8_pmuv3 PMU driver, 7 counters available
machine # [    0.573409] drop_monitor: Initializing network drop monitor service
machine # [    0.537303] tun: Universal TUN/TAP device driver, 1.6
machine # [    0.539801] thunder_xcv, ver 1.0
machine # [    0.540039] thunder_bgx, ver 1.0
machine # [    0.540258] nicpf, ver 1.0
machine # [    0.540695] hns3: Hisilicon Ethernet Network Driver for Hip08 Family - version
machine # [    0.541151] hns3: Copyright (c) 2017 Huawei Corporation.
machine # [    0.541486] hclge is initializing
machine # [    0.541713] e1000: Intel(R) PRO/1000 Network Driver
machine # [    0.542014] e1000: Copyright (c) 1999-2006 Intel Corporation.
machine # [    0.542373] e1000e: Intel(R) PRO/1000 Network Driver
machine # [    0.542675] e1000e: Copyright(c) 1999 - 2015 Intel Corporation.
machine # [    0.580770] ehci-pci 0000:00:0a.0: USB 2.0 started, EHCI 1.00
machine # [    0.543064] igb: Intel(R) Gigabit Ethernet Network Driver
machine # [    0.581405] hub 1-0:1.0: USB hub found
machine # [    0.543416] igb: Copyright (c) 2007-2014 Intel Corporation.
machine # [    0.581671] hub 1-0:1.0: 6 ports detected
machine # [    0.543786] igbvf: Intel(R) Gigabit Virtual Function Network Driver
machine # [    0.544208] igbvf: Copyright (c) 2009 - 2012 Intel Corporation.
machine # [    0.544749] sky2: driver version 1.30
machine # [    0.545942] ehci-pci 0000:00:0a.0: EHCI Host Controller
machine # [    0.546284] ehci-pci 0000:00:0a.0: new USB bus registered, assigned bus number 1
machine # [    0.546852] ehci-pci 0000:00:0a.0: irq 15, io mem 0x10089000
machine # [    0.547495] usbcore: registered new interface driver usb-storage
machine # [    0.548595] rtc-pl031 9010000.pl031: registered as rtc0
machine # [    0.548944] rtc-pl031 9010000.pl031: setting system clock to 2024-02-26T11:27:37 UTC (1708946857)
machine # [    0.549655] i2c_dev: i2c /dev entries driver
machine # [    0.551152] sdhci: Secure Digital Host Controller Interface driver
machine # [    0.551565] sdhci: Copyright(c) Pierre Ossman
machine # [    0.551953] Synopsys Designware Multimedia Card Interface Driver
machine # [    0.552551] sdhci-pltfm: SDHCI platform and OF driver helper
machine # [    0.553223] ledtrig-cpu: registered to indicate activity on CPUs
machine # [    0.591778] NET: Registered PF_INET6 protocol family
machine # [    0.554103] hid: raw HID events driver (C) Jiri Kosina
machine # [    0.554523] usbcore: registered new interface driver usbhid
machine # [    0.554866] usbhid: USB HID core driver
machine # [    0.555686] hw perfevents: enabled with armv8_pmuv3 PMU driver, 7 counters available
machine # [    0.557100] drop_monitor: Initializing network drop monitor service
machine # [    0.595756] Segment Routing with IPv6
machine # [    0.596061] In-situ OAM (IOAM) with IPv6
machine # [    0.596395] NET: Registered PF_PACKET protocol family
machine # [    0.596792] 9pnet: Installing 9P2000 support
machine # [    0.598507] Key type dns_resolver registered
machine # [    0.600914] registered taskstats version 1
machine # [    0.601270] Loading compiled-in X.509 certificates
machine # [    0.565847] ehci-pci 0000:00:0a.0: USB 2.0 started, EHCI 1.00
machine # [    0.566453] hub 1-0:1.0: USB hub found
machine # [    0.566707] hub 1-0:1.0: 6 ports detected
machine # [    0.606206] Key type .fscrypt registered
machine # [    0.606478] Key type fscrypt-provisioning registered
machine # [    0.607212] input: gpio-keys as /devices/platform/gpio-keys/input/input0
machine # [    0.607965] clk: Disabling unused clocks
machine # [    0.608216] ALSA device list:
machine # [    0.608478]   No soundcards found.
machine # [    0.612440] Freeing unused kernel memory: 14144K
machine # [    0.575169] NET: Registered PF_INET6 protocol family
machine # [    0.616460] Run /init as init process
machine # [    0.578929] Segment Routing with IPv6
machine # [    0.579228] In-situ OAM (IOAM) with IPv6
machine # [    0.579516] NET: Registered PF_PACKET protocol family
machine # [    0.579905] 9pnet: Installing 9P2000 support
machine # [    0.581631] Key type dns_resolver registered
machine # [    0.584002] registered taskstats version 1
machine # [    0.584443] Loading compiled-in X.509 certificates
machine # [    0.589288] Key type .fscrypt registered
machine # [    0.589566] Key type fscrypt-provisioning registered
machine # [    0.590283] input: gpio-keys as /devices/platform/gpio-keys/input/input0
machine # [    0.591047] clk: Disabling unused clocks
machine # [    0.591318] ALSA device list:
machine # [    0.591507]   No soundcards found.
machine # [    0.595420] Freeing unused kernel memory: 14144K
machine # [    0.600407] Run /init as init process
machine # [    0.654782] systemd[1]: systemd 255.2 running in system mode (+PAM +AUDIT -SELINUX +APPARMOR +IMA +SMACK +SECCOMP +GCRYPT -GNUTLS +OPENSSL +ACL +BLKID +CURL +ELFUTILS +FIDO2 +IDN2 -IDN +IPTC +KMOD +LIBCRYPTSETUP +LIBFDISK +PCRE2 +PWQUALITY +P11KIT +QRENCODE +TPM2 +BZIP2 +LZ4 +XZ +ZLIB +ZSTD +BPF_FRAMEWORK -XKBCOMMON +UTMP -SYSVINIT default-hierarchy=unified)
machine # [    0.656931] systemd[1]: Detected virtualization qemu.
machine # [    0.657270] systemd[1]: Detected architecture arm64.
machine # [    0.657607] systemd[1]: Running in initrd.
machine # [    0.658178] systemd[1]: No hostname configured, using default hostname.
machine # [    0.658670] systemd[1]: Hostname set to <localhost>.
machine # [    0.659215] systemd[1]: Initializing machine ID from random generator.
machine # [    0.638830] systemd[1]: systemd 255.2 running in system mode (+PAM +AUDIT -SELINUX +APPARMOR +IMA +SMACK +SECCOMP +GCRYPT -GNUTLS +OPENSSL +ACL +BLKID +CURL +ELFUTILS +FIDO2 +IDN2 -IDN +IPTC +KMOD +LIBCRYPTSETUP +LIBFDISK +PCRE2 +PWQUALITY +P11KIT +QRENCODE +TPM2 +BZIP2 +LZ4 +XZ +ZLIB +ZSTD +BPF_FRAMEWORK -XKBCOMMON +UTMP -SYSVINIT default-hierarchy=unified)
machine # [    0.640934] systemd[1]: Detected virtualization qemu.
machine # [    0.641254] systemd[1]: Detected architecture arm64.
machine # [    0.641575] systemd[1]: Running in initrd.
machine # [    0.642107] systemd[1]: No hostname configured, using default hostname.
machine # [    0.642567] systemd[1]: Hostname set to <localhost>.
machine # [    0.643051] systemd[1]: Initializing machine ID from random generator.
machine # [    0.718247] systemd[1]: Queued start job for default target Initrd Default Target.
machine # [    0.729177] systemd[1]: Started Dispatch Password Requests to Console Directory Watch.
machine # [    0.729807] systemd[1]: Expecting device /dev/disk/by-label/nixos...
machine # [    0.730266] systemd[1]: Reached target Path Units.
machine # [    0.730594] systemd[1]: Reached target Slice Units.
machine # [    0.730926] systemd[1]: Reached target Swaps.
machine # [    0.731222] systemd[1]: Reached target Timer Units.
machine # [    0.731715] systemd[1]: Listening on Journal Socket (/dev/log).
machine # [    0.732212] systemd[1]: Listening on Journal Socket.
machine # [    0.732705] systemd[1]: Listening on udev Control Socket.
machine # [    0.733145] systemd[1]: Listening on udev Kernel Socket.
machine # [    0.733512] systemd[1]: Reached target Socket Units.
machine # [    0.736638] systemd[1]: Starting Create List of Static Device Nodes...
machine # [    0.698692] systemd[1]: Queued start job for default target Initrd Default Target.
machine # [    0.744796] systemd[1]: Starting Journal Service...
machine # [    0.748646] systemd[1]: Starting Load Kernel Modules...
machine # [    0.713150] systemd[1]: Started Dispatch Password Requests to Console Directory Watch.
machine # [    0.713757] systemd[1]: Expecting device /dev/disk/by-label/nixos...
machine # [    0.714183] systemd[1]: Reached target Path Units.
machine # [    0.714504] systemd[1]: Reached target Slice Units.
machine # [    0.714820] systemd[1]: Reached target Swaps.
machine # [    0.715113] systemd[1]: Reached target Timer Units.
machine # [    0.715599] systemd[1]: Listening on Journal Socket (/dev/log).
machine # [    0.716135] systemd[1]: Listening on Journal Socket.
machine # [    0.716625] systemd[1]: Listening on udev Control Socket.
machine # [    0.717056] systemd[1]: Listening on udev Kernel Socket.
machine # [    0.717408] systemd[1]: Reached target Socket Units.
machine # [    0.756764] systemd[1]: Starting Create Static Device Nodes in /dev...
machine # [    0.720642] systemd[1]: Starting Create List of Static Device Nodes...
machine # [    0.728773] systemd[1]: Starting Journal Service...
machine # [    0.732758] systemd[1]: Starting Load Kernel Modules...
machine # [    0.738233] systemd[1]: Starting Create Static Device Nodes in /dev...
machine # [    0.777536] systemd[1]: Starting Coldplug All udev Devices...
machine # [    0.780934] systemd[1]: Finished Create List of Static Device Nodes.
machine # [    0.756560] systemd[1]: Starting Coldplug All udev Devices...
machine # [    0.757578] systemd[1]: Finished Create List of Static Device Nodes.
machine # [    0.770778] systemd-journald[73]: Collecting audit messages is disabled.
machine # [    0.812791] systemd[1]: Finished Create Static Device Nodes in /dev.
machine # [    0.813438] systemd[1]: Reached target Preparation for Local File Systems.
machine # [    0.820846] systemd-journald[73]: Collecting audit messages is disabled.
machine # [    0.836402] usb 1-1: new high-speed USB device number 2 using ehci-pci
machine # [    0.801986] systemd[1]: Finished Create Static Device Nodes in /dev.
machine # [    0.840415] device-mapper: ioctl: 4.48.0-ioctl (2023-03-01) initialised: dm-devel@redhat.com
machine # [    0.802600] systemd[1]: Reached target Preparation for Local File Systems.
machine # [    0.852642] systemd[1]: Starting Rule-based Manager for Device Events and Files...
machine # [    0.856466] systemd[1]: Finished Load Kernel Modules.
machine # [    0.820400] usb 1-1: new high-speed USB device number 2 using ehci-pci
machine # [    0.864249] systemd-modules-load[74]: Module 'virtio_balloon' is built in
machine # [    0.864989] systemd-modules-load[74]: Module 'virtio_console' is built in
machine # [    0.865603] systemd-modules-load[74]: Module 'virtio_rng' is built in
machine # [    0.866215] systemd-modules-load[74]: Inserted module 'dm_mod'
machine # [    0.836695] systemd[1]: Starting Rule-based Manager for Device Events and Files...
machine # [    0.835897] systemd-modules-load[74]: Module 'virtio_balloon' is built in
machine # [    0.850214] systemd[1]: Started Journal Service.
machine # [    0.850844] device-mapper: ioctl: 4.48.0-ioctl (2023-03-01) initialised: dm-devel@redhat.com
machine # [    0.888720] systemd[1]: Starting Apply Kernel Variables...
machine # [    0.889180] systemd[1]: Started Journal Service.
machine # [    0.849169] systemd-modules-load[74]: Module 'virtio_console' is built in
machine # [    0.856633] systemd-modules-load[74]: Module 'virtio_rng' is built in
machine # [    0.857375] systemd-modules-load[74]: Inserted module 'dm_mod'
machine # [    0.857938] systemd[1]: Finished Load Kernel Modules.
machine # [    0.892633] systemd-udevd[79]: Using default interface naming scheme 'v255'.
machine # [    0.896277] systemd[1]: Started Rule-based Manager for Device Events and Files.
machine # [    0.901915] systemd[1]: Finished Apply Kernel Variables.
machine # [    0.873023] systemd[1]: Starting Apply Kernel Variables...
machine # [    0.890438] systemd-udevd[79]: Using default interface naming scheme 'v255'.
machine # [    0.904218] systemd[1]: Started Rule-based Manager for Device Events and Files.
machine # [    0.906776] systemd[1]: Finished Apply Kernel Variables.
machine # [    1.011457] input: QEMU QEMU USB Keyboard as /devices/platform/4010000000.pcie/pci0000:00/0000:00:0a.0/usb1/1-1/1-1:1.0/0003:0627:0001.0001/input/input1
machine # [    1.017862] systemd[1]: Finished Coldplug All udev Devices.
machine # [    0.990122] input: QEMU QEMU USB Keyboard as /devices/platform/4010000000.pcie/pci0000:00/0000:00:0a.0/usb1/1-1/1-1:1.0/0003:0627:0001.0001/input/input1
machine # [    1.019189] systemd[1]: Finished Coldplug All udev Devices.
machine # [    1.073959] hid-generic 0003:0627:0001.0001: input,hidraw0: USB HID v1.11 Keyboard [QEMU QEMU USB Keyboard] on usb-0000:00:0a.0-1/input0
machine # [    1.069451] (udev-worker)[95]: Network interface NamePolicy= disabled on kernel command line.
machine # [    1.076352] (udev-worker)[91]: eth1: Config file /etc/systemd/network/40-eth1.link is applied to device based on potentially unpredictable interface name.
machine # [    1.080196] (udev-worker)[91]: Network interface NamePolicy= disabled on kernel command line.
machine # [    1.058417] hid-generic 0003:0627:0001.0001: input,hidraw0: USB HID v1.11 Keyboard [QEMU QEMU USB Keyboard] on usb-0000:00:0a.0-1/input0
machine # [    1.065787] (udev-worker)[92]: eth1: Config file /etc/systemd/network/40-eth1.link is applied to device based on potentially unpredictable interface name.
machine # [    1.068702] (udev-worker)[95]: Network interface NamePolicy= disabled on kernel command line.
machine # [    1.073688] (udev-worker)[92]: Network interface NamePolicy= disabled on kernel command line.
machine # [    1.109191] systemd[1]: Found device /dev/disk/by-label/nixos.
machine # [    1.115639] systemd[1]: Reached target Initrd Root Device.
machine # [    1.103780] systemd[1]: Found device /dev/disk/by-label/nixos.
machine # [    1.105135] systemd[1]: Reached target Initrd Root Device.
machine # [    1.140143] systemd[1]: Starting File System Check on /dev/disk/by-label/nixos...
machine # [    1.120313] systemd[1]: Starting File System Check on /dev/disk/by-label/nixos...
machine # [    1.170870] systemd-fsck[103]: nixos: clean, 11/65536 files, 12955/262144 blocks
machine # [    1.200409] usb 1-2: new high-speed USB device number 3 using ehci-pci
machine # [    1.174037] systemd-fsck[102]: nixos: clean, 11/65536 files, 12955/262144 blocks
machine # [    1.208116] systemd[1]: Finished File System Check on /dev/disk/by-label/nixos.
machine # [    1.188423] usb 1-2: new high-speed USB device number 3 using ehci-pci
machine # [    1.222589] systemd[1]: Mounting /sysroot...
machine # [    1.235169] EXT4-fs (vda): mounted filesystem 08a7b77f-1608-4d64-8bc6-8cb44306138b r/w with ordered data mode. Quota mode: none.
machine # [    1.196813] systemd[1]: Finished File System Check on /dev/disk/by-label/nixos.
machine # [    1.233925] systemd[1]: Mounted /sysroot.
machine # [    1.234390] systemd[1]: Reached target Initrd Root File System.
machine # [    1.245178] systemd[1]: Starting Mountpoints Configured in the Real Root...
machine # [    1.218024] systemd[1]: Mounting /sysroot...
machine # [    1.224782] EXT4-fs (vda): mounted filesystem 3012d2de-9e1f-492d-a125-df9f9806454b r/w with ordered data mode. Quota mode: none.
machine # [    1.226435] systemd[1]: Mounted /sysroot.
machine # [    1.226934] systemd[1]: Reached target Initrd Root File System.
machine # [    1.265251] systemd[1]: Starting rw-etc.service...
machine # [    1.274311] systemd[1]: rw-etc.service: Deactivated successfully.
machine # [    1.276432] systemd[1]: Finished rw-etc.service.
machine # [    1.246284] systemd[1]: Mounting /sysroot/nix/.ro-store...
machine # [    1.280186] systemd-sysroot-fstab-check[110]: /sysroot should be mounted in the initrd, will request daemon-reload.
machine # [    1.282321] systemd[1]: Reloading requested from client PID 110 ('systemd-fstab-g') (unit initrd-parse-etc.service)...
machine # [    1.285507] systemd[1]: Reloading...
machine # [    1.269013] systemd[1]: Mounting /sysroot/nix/.rw-store...
machine # [    1.279805] systemd[1]: Mounting /sysroot/tmp/shared...
machine # [    1.282686] systemd[1]: Mounting /sysroot/tmp/xchg...
machine # [    1.309471] systemd[1]: Starting Mountpoints Configured in the Real Root...
machine # [    1.311955] systemd[1]: Mounted /sysroot/nix/.ro-store.
machine # [    1.313602] systemd[1]: Mounted /sysroot/nix/.rw-store.
machine # [    1.362486] input: QEMU QEMU USB Tablet as /devices/platform/4010000000.pcie/pci0000:00/0000:00:0a.0/usb1/1-2/1-2:1.0/0003:0627:0001.0002/input/input2
machine # [    1.365235] hid-generic 0003:0627:0001.0002: input,hidraw1: USB HID v0.01 Mouse [QEMU QEMU USB Tablet] on usb-0000:00:0a.0-2/input0
machine # [    1.334275] systemd[1]: Starting rw-store.service...
machine # [    1.340231] systemd[1]: Mounted /sysroot/tmp/shared.
machine # [    1.340874] systemd-sysroot-fstab-check[115]: /sysroot should be mounted in the initrd, will request daemon-reload.
machine # [    1.352519] input: QEMU QEMU USB Tablet as /devices/platform/4010000000.pcie/pci0000:00/0000:00:0a.0/usb1/1-2/1-2:1.0/0003:0627:0001.0002/input/input2
machine # [    1.350521] systemd[1]: Mounted /sysroot/tmp/xchg.
machine # [    1.355844] hid-generic 0003:0627:0001.0002: input,hidraw1: USB HID v0.01 Mouse [QEMU QEMU USB Tablet] on usb-0000:00:0a.0-2/input0
machine # [    1.361793] systemd[1]: Reloading requested from client PID 115 ('systemd-fstab-g') (unit initrd-parse-etc.service)...
machine # [    1.364853] systemd[1]: Reloading...
machine # [    1.463111] systemd[1]: Reloading finished in 178 ms.
machine # [    1.481870] systemd-sysroot-fstab-check[110]: Requesting initrd-fs.target/start/replace...
machine # [    1.493157] systemd-sysroot-fstab-check[110]: Requesting swap.target/start/replace...
machine # [    1.499511] systemd[1]: Starting rw-etc.service...
machine # [    1.506990] systemd[1]: rw-etc.service: Deactivated successfully.
machine # [    1.518227] systemd[1]: Finished rw-etc.service.
machine # [    1.556535] systemd[1]: initrd-parse-etc.service: Deactivated successfully.
machine # [    1.558473] systemd[1]: Finished Mountpoints Configured in the Real Root.
machine # [    1.541357] systemd[1]: Reloading finished in 177 ms.
machine # [    1.557351] systemd-sysroot-fstab-check[115]: Requesting initrd-fs.target/start/replace...
machine # [    1.565389] systemd[1]: rw-store.service: Deactivated successfully.
machine # [    1.568197] systemd[1]: Finished rw-store.service.
machine # [    1.570074] systemd-sysroot-fstab-check[115]: Requesting swap.target/start/replace...
machine # [    1.582994] systemd[1]: Starting rw-store.service...
machine # [    1.591511] systemd[1]: rw-store.service: Deactivated successfully.
machine # [    1.593296] systemd[1]: Finished rw-store.service.
machine # [    1.626038] systemd[1]: initrd-parse-etc.service: Deactivated successfully.
machine # [    1.627491] systemd[1]: Finished Mountpoints Configured in the Real Root.
machine # [    1.725724] systemd[1]: Starting Virtual Console Setup...
machine # [    1.747994] systemd[1]: Finished Virtual Console Setup.
machine # [    1.781205] systemd[1]: Mounting /sysroot/nix/.ro-store...
machine # [    1.790161] systemd[1]: Mounting /sysroot/nix/.rw-store...
machine # [    1.794833] systemd[1]: Mounting /sysroot/tmp/shared...
machine # [    1.761253] systemd[1]: Starting Virtual Console Setup...
machine # [    1.800418] systemd[1]: Mounting /sysroot/tmp/xchg...
machine # [    1.802219] systemd[1]: Mounted /sysroot/nix/.ro-store.
machine # [    1.776409] systemd[1]: Mounting /sysroot/nix/store...
machine # [    1.814197] systemd[1]: Mounted /sysroot/nix/.rw-store.
machine # [    1.830583] systemd[1]: Starting rw-store.service...
machine # [    1.833171] systemd[1]: rw-store.service: Deactivated successfully.
machine # [    1.833803] systemd[1]: Finished rw-store.service.
machine # [    1.802476] systemd[1]: Mounted /sysroot/nix/store.
machine # [    1.840503] systemd[1]: Mounting /sysroot/nix/store...
machine # [    1.845059] systemd[1]: Mounted /sysroot/tmp/xchg.
machine # [    1.812264] systemd[1]: Mounting /run/etc-metadata...
machine # [    1.814905] systemd[1]: Finished Virtual Console Setup.
machine # [    1.825912] loop0: detected capacity change from 0 to 72
machine # [    1.861243] systemd[1]: Mounted /sysroot/tmp/shared.
machine # [    1.832875] erofs: (device loop0): mounted with root inode @ nid 36.
machine # [    1.831176] systemd[1]: Mounted /run/etc-metadata.
machine # [    1.834333] systemd[1]: Reached target Local File Systems.
machine # [    1.875569] systemd[1]: Mounted /sysroot/nix/store.
machine # [    1.848449] systemd[1]: Mounting /sysroot/etc...
machine # [    1.851828] systemd[1]: Starting Create Volatile Files and Directories...
machine # [    1.860347] systemd[1]: Mounted /sysroot/etc.
machine # [    1.861495] systemd[1]: Reached target Initrd File Systems.
machine # [    1.870599] systemd[1]: Finished Create Volatile Files and Directories.
machine # [    1.872196] systemd[1]: Reached target System Initialization.
machine # [    1.876388] systemd[1]: Reached target Basic System.
machine # [    1.876869] systemd[1]: System is tainted: var-run-bad
machine # [    1.888435] systemd[1]: Starting NixOS Activation...
machine # [    2.041303] initrd-nixos-activation-start[158]: booting system configuration /nix/store/j2f93l94vajlzi2z8x83znb0iy23prry-nixos-system-machine-24.05pre-git
machine # [    2.098263] initrd-nixos-activation-start[184]: install: cannot change permissions of ‘/etc/nixos’: No such file or directory
machine # [    2.104926] initrd-nixos-activation-start[158]: running activation script...
machine # [    2.691566] initrd-nixos-activation-start[158]: /nix/store/j2f93l94vajlzi2z8x83znb0iy23prry-nixos-system-machine-24.05pre-git/prepare-root: line 133: /etc/machine-id: Read-only file system
machine # [    2.695139] systemd[1]: initrd-nixos-activation.service: Deactivated successfully.
machine # [    2.695845] systemd[1]: Finished NixOS Activation.
machine # [    2.700327] systemd[1]: Reached target Initrd Default Target.
machine # [    2.712445] systemd[1]: Starting Cleaning Up and Shutting Down Daemons...
machine # [    2.721246] systemd[1]: Stopped target Initrd Default Target.
machine # [    2.722272] systemd[1]: Stopped target Basic System.
machine # [    2.722926] systemd[1]: Stopped target Initrd Root Device.
machine # [    2.723629] systemd[1]: Stopped target Path Units.
machine # [    2.724484] systemd[1]: systemd-ask-password-console.path: Deactivated successfully.
machine # [    2.741647] systemd[1]: Stopped Dispatch Password Requests to Console Directory Watch.
machine # [    2.742362] systemd[1]: Stopped target Slice Units.
machine # [    2.742747] systemd[1]: Stopped target Socket Units.
machine # [    2.743116] systemd[1]: Stopped target System Initialization.
machine # [    2.743529] systemd[1]: Stopped target Swaps.
machine # [    2.743891] systemd[1]: Stopped target Timer Units.
machine # [    2.748335] systemd[1]: kmod-static-nodes.service: Deactivated successfully.
machine # [    2.748891] systemd[1]: Stopped Create List of Static Device Nodes.
machine # [    2.784598] systemd[1]: Mounting /run/etc-metadata...
machine # [    2.796802] loop0: detected capacity change from 0 to 72
machine # [    2.803855] erofs: (device loop0): mounted with root inode @ nid 36.
machine # [    2.764111] systemd[1]: Starting rw-store.service...
machine # [    2.765502] systemd[1]: systemd-sysctl.service: Deactivated successfully.
machine # [    2.769666] systemd[1]: Stopped Apply Kernel Variables.
machine # [    2.770188] systemd[1]: systemd-modules-load.service: Deactivated successfully.
machine # [    2.770717] systemd[1]: Stopped Load Kernel Modules.
machine # [    2.771082] systemd[1]: systemd-tmpfiles-setup.service: Deactivated successfully.
machine # [    2.810453] systemd[1]: Mounted /run/etc-metadata.
machine # [    2.813692] systemd[1]: Reached target Local File Systems.
machine # [    2.771599] systemd[1]: Stopped Create Volatile Files and Directories.
machine # [    2.775152] systemd[1]: Stopped target Local File Systems.
machine # [    2.776338] systemd[1]: Stopped target Preparation for Local File Systems.
machine # [    2.778032] systemd[1]: systemd-udev-trigger.service: Deactivated successfully.
machine # [    2.779822] systemd[1]: Stopped Coldplug All udev Devices.
machine # [    2.782859] systemd[1]: Stopping Rule-based Manager for Device Events and Files...
machine # [    2.783531] systemd[1]: systemd-vconsole-setup.service: Deactivated successfully.
machine # [    2.784287] systemd[1]: Stopped Virtual Console Setup.
machine # [    2.785046] systemd[1]: rw-store.service: Deactivated successfully.
machine # [    2.786023] systemd[1]: Finished rw-store.service.
machine # [    2.786432] systemd[1]: initrd-cleanup.service: Deactivated successfully.
machine # [    2.786915] systemd[1]: Finished Cleaning Up and Shutting Down Daemons.
machine # [    2.800806] systemd[1]: systemd-udevd.service: Deactivated successfully.
machine # [    2.836219] systemd[1]: Mounting /sysroot/etc...
machine # [    2.803313] systemd[1]: Stopped Rule-based Manager for Device Events and Files.
machine # [    2.803999] systemd[1]: systemd-udevd-control.socket: Deactivated successfully.
machine # [    2.839136] systemd[1]: Starting Create Volatile Files and Directories...
machine # [    2.808234] systemd[1]: Closed udev Control Socket.
machine # [    2.808838] systemd[1]: systemd-udevd-kernel.socket: Deactivated successfully.
machine # [    2.809365] systemd[1]: Closed udev Kernel Socket.
machine # [    2.845892] systemd[1]: Mounted /sysroot/etc.
machine # [    2.846991] systemd[1]: Reached target Initrd File Systems.
machine # [    2.855809] systemd[1]: Finished Create Volatile Files and Directories.
machine # [    2.857537] systemd[1]: Reached target System Initialization.
machine # [    2.824122] systemd[1]: Starting Cleanup udev Database...
machine # [    2.824721] systemd[1]: systemd-tmpfiles-setup-dev.service: Deactivated successfully.
machine # [    2.825502] systemd[1]: Stopped Create Static Device Nodes in /dev.
machine # [    2.860194] systemd[1]: Reached target Basic System.
machine # [    2.860676] systemd[1]: System is tainted: var-run-bad
machine # [    2.870517] systemd[1]: Starting NixOS Activation...
machine # [    2.837000] systemd[1]: initrd-udevadm-cleanup-db.service: Deactivated successfully.
machine # [    2.838823] systemd[1]: Finished Cleanup udev Database.
machine # [    2.839344] systemd[1]: Reached target Switch Root.
machine # [    2.848552] systemd[1]: Starting Switch Root...
machine # [    2.858253] systemd[1]: Switching root.
machine # [    2.907713] systemd-journald[73]: Received SIGTERM from PID 1 (systemd).
machine # [    3.021735] initrd-nixos-activation-start[159]: booting system configuration /nix/store/r1bq4zv4jpiyb8l5ygq1jyyj514rdi4c-nixos-system-machine-24.05pre-git
machine # [    3.086341] initrd-nixos-activation-start[159]: running activation script...
machine # [    3.082165] systemd[1]: systemd 255.2 running in system mode (+PAM +AUDIT -SELINUX +APPARMOR +IMA +SMACK +SECCOMP +GCRYPT -GNUTLS +OPENSSL +ACL +BLKID +CURL +ELFUTILS +FIDO2 +IDN2 -IDN +IPTC +KMOD +LIBCRYPTSETUP +LIBFDISK +PCRE2 +PWQUALITY +P11KIT +QRENCODE +TPM2 +BZIP2 +LZ4 +XZ +ZLIB +ZSTD +BPF_FRAMEWORK -XKBCOMMON +UTMP -SYSVINIT default-hierarchy=unified)
machine # [    3.084149] systemd[1]: Detected virtualization qemu.
machine # [    3.084514] systemd[1]: Detected architecture arm64.
machine # [    3.084867] systemd[1]: Detected first boot.
machine # [    3.087311] systemd[1]: Hostname set to <machine>.
machine # [    3.087666] systemd[1]: System cannot boot: Missing /etc/machine-id and /etc is mounted read-only.
machine # [    3.088236] systemd[1]: Booting up is supported only when:
machine # [    3.088636] systemd[1]: 1) /etc/machine-id exists and is populated.
machine # [    3.089028] systemd[1]: 2) /etc/machine-id exists and is empty.
machine # [    3.089399] systemd[1]: 3) /etc/machine-id is missing and /etc is writable.
machine # [    3.204403] systemd[1]: bpf-lsm: LSM BPF program attached
machine # [    3.989030] systemd[1]: initrd-nixos-activation.service: Deactivated successfully.
machine # [    3.990886] systemd[1]: Finished NixOS Activation.
machine # [    3.991288] systemd[1]: Reached target Initrd Default Target.
machine # [    4.008197] systemd[1]: Starting Cleaning Up and Shutting Down Daemons...
machine # [    4.014304] systemd[1]: Stopped target Initrd Default Target.
machine # [    4.015210] systemd[1]: Stopped target Basic System.
machine # [    4.015868] systemd[1]: Stopped target Initrd Root Device.
machine # [    4.016906] systemd[1]: Stopped target Path Units.
machine # [    4.017300] systemd[1]: systemd-ask-password-console.path: Deactivated successfully.
machine # [    4.033802] systemd[1]: Stopped Dispatch Password Requests to Console Directory Watch.
machine # [    4.034503] systemd[1]: Stopped target Slice Units.
machine # [    4.034871] systemd[1]: Stopped target Socket Units.
machine # [    4.035244] systemd[1]: Stopped target System Initialization.
machine # [    4.035657] systemd[1]: Stopped target Swaps.
machine # [    4.035990] systemd[1]: Stopped target Timer Units.
machine # [    4.040308] systemd[1]: kmod-static-nodes.service: Deactivated successfully.
machine # [    4.040861] systemd[1]: Stopped Create List of Static Device Nodes.
machine # [    4.054987] systemd[1]: Starting rw-etc.service...
machine # [    4.060686] systemd[1]: Starting rw-store.service...
machine # [    4.074483] systemd[1]: systemd-sysctl.service: Deactivated successfully.
machine # [    4.075483] systemd[1]: Stopped Apply Kernel Variables.
machine # [    4.075936] systemd[1]: systemd-modules-load.service: Deactivated successfully.
machine # [    4.076532] systemd[1]: Stopped Load Kernel Modules.
machine # [    4.076914] systemd[1]: systemd-tmpfiles-setup.service: Deactivated successfully.
machine # [    4.077455] systemd[1]: Stopped Create Volatile Files and Directories.
machine # [    4.078030] systemd[1]: Stopped target Local File Systems.
machine # [    4.078456] systemd[1]: Stopped target Preparation for Local File Systems.
machine # [    4.078949] systemd[1]: systemd-udev-trigger.service: Deactivated successfully.
machine # [    4.079476] systemd[1]: Stopped Coldplug All udev Devices.
machine # [    4.079889] systemd[1]: Stopping Rule-based Manager for Device Events and Files...
machine # [    4.086129] systemd[1]: systemd-vconsole-setup.service: Deactivated successfully.
machine # [    4.086729] systemd[1]: Stopped Virtual Console Setup.
machine # [    4.087618] systemd[1]: rw-etc.service: Deactivated successfully.
machine # [    4.089437] systemd[1]: Finished rw-etc.service.
machine # [    4.089885] systemd[1]: initrd-cleanup.service: Deactivated successfully.
machine # [    4.090376] systemd[1]: Finished Cleaning Up and Shutting Down Daemons.
machine # [    4.090848] systemd[1]: rw-store.service: Deactivated successfully.
machine # [    4.091311] systemd[1]: Finished rw-store.service.
machine # [    4.091682] systemd[1]: systemd-udevd.service: Deactivated successfully.
machine # [    4.096304] systemd[1]: Stopped Rule-based Manager for Device Events and Files.
machine # [    4.096889] systemd[1]: systemd-udevd-control.socket: Deactivated successfully.
machine # [    4.097416] systemd[1]: Closed udev Control Socket.
machine # [    4.100323] systemd[1]: systemd-udevd-kernel.socket: Deactivated successfully.
machine # [    4.100947] systemd[1]: Closed udev Kernel Socket.
machine # [    4.112948] systemd[1]: Starting Cleanup udev Database...
machine # [    4.113483] systemd[1]: systemd-tmpfiles-setup-dev.service: Deactivated successfully.
machine # [    4.114119] systemd[1]: Stopped Create Static Device Nodes in /dev.
machine # [    4.123379] systemd[1]: initrd-udevadm-cleanup-db.service: Deactivated successfully.
machine # [    4.126382] systemd[1]: Finished Cleanup udev Database.
machine # [    4.127972] systemd[1]: Reached target Switch Root.
machine # [    4.144359] systemd[1]: Starting Switch Root...
machine # [    4.154344] systemd[1]: Switching root.
machine # [    4.203621] systemd-journald[73]: Received SIGTERM from PID 1 (systemd).
machine # [    4.210476] systemd[1]: Failed to populate /etc with preset unit settings, ignoring: Read-only file system
machine # [    4.381344] systemd[1]: systemd 255.2 running in system mode (+PAM +AUDIT -SELINUX +APPARMOR +IMA +SMACK +SECCOMP +GCRYPT -GNUTLS +OPENSSL +ACL +BLKID +CURL +ELFUTILS +FIDO2 +IDN2 -IDN +IPTC +KMOD +LIBCRYPTSETUP +LIBFDISK +PCRE2 +PWQUALITY +P11KIT +QRENCODE +TPM2 +BZIP2 +LZ4 +XZ +ZLIB +ZSTD +BPF_FRAMEWORK -XKBCOMMON +UTMP -SYSVINIT default-hierarchy=unified)
machine # [    4.383370] systemd[1]: Detected virtualization qemu.
machine # [    4.383692] systemd[1]: Detected architecture arm64.
machine # [    4.386090] systemd[1]: Hostname set to <machine>.
machine # [    4.386703] systemd[1]: Initializing machine ID from random generator.
machine # [    4.504457] systemd[1]: bpf-lsm: LSM BPF program attached
machine # [    4.633652] systemd[1]: initrd-switch-root.service: Deactivated successfully.
machine # [    4.645064] systemd[1]: Stopped initrd-switch-root.service.
machine # [    4.646520] systemd[1]: systemd-journald.service: Scheduled restart job, restart counter is at 1.
machine # [    4.647878] systemd[1]: Created slice Slice /system/getty.
machine # [    4.649308] systemd[1]: Created slice Slice /system/modprobe.
machine # [    4.650203] systemd[1]: Created slice User and Session Slice.
machine # [    4.650698] systemd[1]: Started Dispatch Password Requests to Console Directory Watch.
machine # [    4.651251] systemd[1]: Started Forward Password Requests to Wall Directory Watch.
machine # [    4.651745] systemd[1]: Expecting device /dev/hvc0...
machine # [    4.652093] systemd[1]: Expecting device /dev/ttyAMA0...
machine # [    4.652588] systemd[1]: Expecting device /sys/subsystem/net/devices/eth1...
machine # [    4.653057] systemd[1]: Reached target Local Encrypted Volumes.
machine # [    4.653459] systemd[1]: Stopped target initrd-fs.target.
machine # [    4.653817] systemd[1]: Stopped target initrd-root-fs.target.
machine # [    4.654201] systemd[1]: Stopped target initrd-switch-root.target.
machine # [    4.654622] systemd[1]: Reached target Containers.
machine # [    4.654971] systemd[1]: Reached target Path Units.
machine # [    4.655306] systemd[1]: Reached target Remote File Systems.
machine # [    4.655688] systemd[1]: Reached target Slice Units.
machine # [    4.656025] systemd[1]: Reached target Swaps.
machine # [    4.659884] systemd[1]: Listening on Process Core Dump Socket.
machine # [    4.661188] systemd[1]: Listening on Userspace Out-Of-Memory (OOM) Killer Socket.
machine # [    4.663369] systemd[1]: Listening on udev Control Socket.
machine # [    4.664071] systemd[1]: Listening on udev Kernel Socket.
machine # [    4.672645] systemd[1]: Mounting Huge Pages File System...
machine # [    4.675186] systemd[1]: Mounting POSIX Message Queue File System...
machine # [    4.681555] systemd[1]: Mounting Kernel Debug File System...
machine # [    4.696830] systemd[1]: Starting Create List of Static Device Nodes...
machine # [    4.720777] systemd[1]: Starting Load Kernel Module configfs...
machine # [    4.725424] systemd[1]: Starting Load Kernel Module drm...
machine # [    4.730493] systemd[1]: Starting Load Kernel Module efi_pstore...
machine # [    4.744891] systemd[1]: Starting Load Kernel Module fuse...
machine # [    4.756257] systemd[1]: Starting mount-pstore.service...
machine # [    4.768779] systemd[1]: Starting Create SUID/SGID Wrappers...
machine # [    4.783285] systemd[1]: Starting Journal Service...
machine # [    4.801127] systemd[1]: Starting Load Kernel Modules...
machine # [    4.876658] systemd[1]: Starting Remount Root and Kernel File Systems...
machine # [    4.924413] systemd[1]: Starting Coldplug All udev Devices...
machine # [    4.931831] systemd[1]: Mounted Huge Pages File System.
machine # [    4.932329] systemd[1]: Mounted POSIX Message Queue File System.
machine # [    4.932863] systemd[1]: Mounted Kernel Debug File System.
machine # [    4.955902] systemd[1]: Finished Create List of Static Device Nodes.
machine # [    4.962235] systemd[1]: modprobe@configfs.service: Deactivated successfully.
machine # [    4.968906] systemd[1]: Finished Load Kernel Module configfs.
machine # [    5.008627] systemd[1]: Mounting Kernel Configuration File System...
machine # [    5.056679] systemd[1]: Starting Create Static Device Nodes in /dev gracefully...
machine # [    5.057459] systemd[1]: modprobe@drm.service: Deactivated successfully.
machine # [    5.066258] systemd[1]: Finished Load Kernel Module drm.
machine # [    5.068852] systemd[1]: modprobe@efi_pstore.service: Deactivated successfully.
machine # [    5.096725] systemd[1]: Finished Load Kernel Module efi_pstore.
machine # [    5.127918] fuse: init (API version 7.39)
machine # [    5.142029] systemd-journald[255]: Collecting audit messages is disabled.
machine # [    5.152567] systemd[1]: modprobe@fuse.service: Deactivated successfully.
machine # [    5.152816] systemd[1]: Queued start job for default target Multi-User System.
machine # [    5.156492] systemd[1]: systemd-journald.service: Deactivated successfully.
machine # [    5.175816] systemd[1]: Finished Load Kernel Module fuse.
machine # [    5.191155] systemd[1]: Started Journal Service.
machine # [    5.203155] bridge: filtering via arp/ip/ip6tables is no longer available by default. Update your scripts to load br_netfilter if you need this.
machine # [    5.201903] systemd-modules-load[256]: Inserted module 'bridge'
machine # [    5.208900] systemd-modules-load[256]: Inserted module 'macvlan'
machine # [    5.216350] systemd-modules-load[256]: Inserted module 'tap'
machine # [    5.217674] systemd-modules-load[256]: Module 'tun' is built in
machine # [    5.221900] systemd-modules-load[256]: Module 'loop' is built in
machine # [    5.224648] systemd-modules-load[256]: Module 'atkbd' is built in
machine # [    5.249522] systemd[1]: Finished Load Kernel Modules.
machine # [    5.281642] systemd[1]: Mounted Kernel Configuration File System.
machine # [    5.311947] EXT4-fs (vda): re-mounted 3012d2de-9e1f-492d-a125-df9f9806454b r/w. Quota mode: none.
machine # [    5.316791] systemd[1]: Mounting FUSE Control File System...
machine # [    5.324690] systemd-tmpfiles[260]: /etc/tmpfiles.d/journal-nocow.conf:26: Failed to resolve specifier: uninitialized /etc/ detected, skipping.
machine # [    5.329534] systemd-tmpfiles[260]: All rules containing unresolvable specifiers will be skipped.
machine # [    5.333403] systemd[1]: Starting Firewall...
machine # [    5.339409] systemd[1]: Starting Apply Kernel Variables...
machine # [    5.369310] systemd[1]: Finished Remount Root and Kernel File Systems.
machine # [    5.400479] systemd[1]: Finished Create Static Device Nodes in /dev gracefully.
machine # [    5.477674] systemd[1]: initrd-switch-root.service: Deactivated successfully.
machine # [    5.489223] systemd[1]: Stopped initrd-switch-root.service.
machine # [    5.490643] systemd[1]: systemd-journald.service: Scheduled restart job, restart counter is at 1.
machine # [    5.446388] systemd[1]: Starting Flush Journal to Persistent Storage...
machine # [    5.491907] systemd[1]: Created slice Slice /system/getty.
machine # [    5.493258] systemd[1]: Created slice Slice /system/modprobe.
machine # [    5.494140] systemd[1]: Created slice User and Session Slice.
machine # [    5.494636] systemd[1]: Started Dispatch Password Requests to Console Directory Watch.
machine # [    5.495324] systemd[1]: Started Forward Password Requests to Wall Directory Watch.
machine # [    5.495831] systemd[1]: Expecting device /dev/hvc0...
machine # [    5.496162] systemd[1]: Expecting device /dev/ttyAMA0...
machine # [    5.496590] systemd[1]: Expecting device /sys/subsystem/net/devices/eth1...
machine # [    5.497059] systemd[1]: Reached target Local Encrypted Volumes.
machine # [    5.497450] systemd[1]: Stopped target initrd-fs.target.
machine # [    5.497795] systemd[1]: Stopped target initrd-root-fs.target.
machine # [    5.498188] systemd[1]: Stopped target initrd-switch-root.target.
machine # [    5.498599] systemd[1]: Reached target Containers.
machine # [    5.498929] systemd[1]: Reached target Path Units.
machine # [    5.499254] systemd[1]: Reached target Remote File Systems.
machine # [    5.499619] systemd[1]: Reached target Slice Units.
machine # [    5.499945] systemd[1]: Reached target Swaps.
machine # [    5.503149] systemd[1]: Listening on Process Core Dump Socket.
machine # [    5.504485] systemd[1]: Listening on Userspace Out-Of-Memory (OOM) Killer Socket.
machine # [    5.506472] systemd[1]: Listening on udev Control Socket.
machine # [    5.507146] systemd[1]: Listening on udev Kernel Socket.
machine # [    5.467073] systemd[1]: Starting Load/Save OS Random Seed...
machine # [    5.520522] systemd[1]: Mounting Huge Pages File System...
machine # [    5.523059] systemd[1]: Mounting POSIX Message Queue File System...
machine # [    5.525635] systemd[1]: Mounting Kernel Debug File System...
machine # [    5.531437] systemd[1]: Starting Create List of Static Device Nodes...
machine # [    5.490142] systemd[1]: Starting Create Static Device Nodes in /dev...
machine # [    5.491896] systemd[1]: Mounted FUSE Control File System.
machine # [    5.537782] systemd[1]: Starting Load Kernel Module configfs...
machine # [    5.541549] systemd[1]: Starting Load Kernel Module drm...
machine # [    5.556202] systemd[1]: Starting Load Kernel Module efi_pstore...
machine # [    5.562965] systemd[1]: Starting Load Kernel Module fuse...
machine # [    5.568303] systemd[1]: Starting mount-pstore.service...
machine # [    5.592988] systemd[1]: Starting Create SUID/SGID Wrappers...
machine # [    5.624876] systemd[1]: Starting Journal Service...
machine # [    5.604797] systemd[1]: Finished Apply Kernel Variables.
machine # [    5.621771] systemd-journald[255]: Received client request to flush runtime journal.
machine # [    5.658728] systemd[1]: Starting Load Kernel Modules...
machine # [    5.692633] systemd[1]: Starting Remount Root and Kernel File Systems...
machine # [    5.667362] systemd[1]: Finished Load/Save OS Random Seed.
machine # [    5.673768] systemd-tmpfiles[313]: /etc/tmpfiles.d/journal-nocow.conf:26: Failed to resolve specifier: uninitialized /etc/ detected, skipping.
machine # [    5.720627] systemd[1]: Starting Coldplug All udev Devices...
machine # [    5.681322] systemd-tmpfiles[313]: All rules containing unresolvable specifiers will be skipped.
machine # [    5.737695] systemd[1]: Mounted Huge Pages File System.
machine # [    5.742843] fuse: init (API version 7.39)
machine # [    5.691574] systemd[1]: Finished Flush Journal to Persistent Storage.
machine # [    5.750148] systemd[1]: Mounted POSIX Message Queue File System.
machine # [    5.753828] systemd[1]: Mounted Kernel Debug File System.
machine # [    5.717515] systemd[1]: Finished Create Static Device Nodes in /dev.
machine # [    5.720671] systemd[1]: Reached target Preparation for Local File Systems.
machine # [    5.783912] systemd[1]: Finished Create List of Static Device Nodes.
machine # [    5.794748] systemd[1]: modprobe@configfs.service: Deactivated successfully.
machine # [    5.804832] systemd[1]: Finished Load Kernel Module configfs.
machine # [    5.761628] systemd[1]: Reached target Local File Systems.
machine # [    5.809106] systemd[1]: modprobe@drm.service: Deactivated successfully.
machine # [    5.767589] systemd[1]: Starting Create Volatile Files and Directories...
machine # [    5.772989] systemd[1]: Starting Rule-based Manager for Device Events and Files...
machine # [    5.818460] systemd[1]: Finished Load Kernel Module drm.
machine # [    5.834853] systemd[1]: modprobe@efi_pstore.service: Deactivated successfully.
machine # [    5.840654] systemd[1]: Finished Load Kernel Module efi_pstore.
machine # [    5.842411] systemd[1]: modprobe@fuse.service: Deactivated successfully.
machine # [    5.861322] systemd[1]: Finished Load Kernel Module fuse.
machine # [    5.871073] systemd-journald[263]: Collecting audit messages is disabled.
machine # [    5.832474] systemd[1]: Finished Coldplug All udev Devices.
machine # [    5.878914] systemd[1]: Mounting FUSE Control File System...
machine # [    5.841345] systemd-tmpfiles[346]: /etc/tmpfiles.d/journal-nocow.conf:26: Failed to resolve specifier: uninitialized /etc/ detected, skipping.
machine # [    5.844208] systemd-tmpfiles[346]: All rules containing unresolvable specifiers will be skipped.
machine # [    5.890173] systemd[1]: Queued start job for default target Multi-User System.
machine # [    5.890938] systemd[1]: systemd-journald.service: Deactivated successfully.
machine # [    5.875201] systemd-tmpfiles[346]: Failed to create symlink '/etc/mtab': Read-only file system
machine # [    5.876619] systemd-tmpfiles[346]: Failed to create file /etc/NIXOS: Read-only file system
machine # [    5.927742] systemd[1]: Mounting Kernel Configuration File System...
machine # [    5.936489] EXT4-fs (vda): re-mounted 08a7b77f-1608-4d64-8bc6-8cb44306138b r/w. Quota mode: none.
machine # [    5.901597] systemd[1]: Finished Create Volatile Files and Directories.
machine # [    5.912366] systemd-udevd[349]: Using default interface naming scheme 'v255'.
machine # [    5.913518] systemd[1]: Starting Rebuild Journal Catalog...
machine # [    5.957320] systemd[1]: Starting Create Static Device Nodes in /dev gracefully...
machine # [    5.958498] systemd[1]: Started Journal Service.
machine # [    5.922051] systemd[1]: Starting Userspace Out-Of-Memory (OOM) Killer...
machine # [    5.927948] systemd[1]: Starting Record System Boot/Shutdown in UTMP...
machine # [    5.978297] systemd[1]: Finished Remount Root and Kernel File Systems.
machine # [    6.031957] bridge: filtering via arp/ip/ip6tables is no longer available by default. Update your scripts to load br_netfilter if you need this.
machine # [    6.032644] systemd-modules-load[264]: Inserted module 'bridge'
machine # [    6.037385] systemd-modules-load[264]: Inserted module 'macvlan'
machine # [    6.044135] systemd-modules-load[264]: Inserted module 'tap'
machine # [    6.052091] systemd-modules-load[264]: Module 'tun' is built in
machine # [    6.052605] systemd-modules-load[264]: Module 'loop' is built in
machine # [    6.056275] systemd-modules-load[264]: Module 'atkbd' is built in
machine # [    6.082369] systemd[1]: Finished Load Kernel Modules.
machine # [    6.106850] systemd[1]: Mounted FUSE Control File System.
machine # [    6.156584] systemd[1]: Starting Firewall...
machine # [    6.161994] systemd[1]: Starting Flush Journal to Persistent Storage...
machine # [    6.144300] systemd[1]: suid-sgid-wrappers.service: Deactivated successfully.
machine # [    6.149725] systemd[1]: Finished Create SUID/SGID Wrappers.
machine # [    6.189387] systemd[1]: Starting Load/Save OS Random Seed...
machine # [    6.237567] systemd[1]: Starting Apply Kernel Variables...
machine # [    6.238389] systemd[1]: Mounted Kernel Configuration File System.
machine # [    6.261410] systemd[1]: Finished Record System Boot/Shutdown in UTMP.
machine # [    6.310387] systemd[1]: Finished Coldplug All udev Devices.
machine # [    6.289578] systemd[1]: Finished Rebuild Journal Catalog.
machine # [    6.304831] systemd-oomd[380]: No swap; memory pressure usage will be degraded
machine # [    6.307840] systemd[1]: Starting Update is Completed...
machine # [    6.311264] systemd[1]: Started Rule-based Manager for Device Events and Files.
machine # [    6.311911] systemd[1]: Started Userspace Out-Of-Memory (OOM) Killer.
machine # [    6.369421] systemd[1]: Starting Load Kernel Module configfs...
machine # [    6.393766] systemd[1]: Finished Update is Completed.
machine # [    6.425418] systemd[1]: Finished Create Static Device Nodes in /dev gracefully.
machine # [    6.452163] systemd-journald[263]: Received client request to flush runtime journal.
machine # [    6.423318] systemd[1]: modprobe@configfs.service: Deactivated successfully.
machine # [    6.428713] systemd[1]: Finished Load Kernel Module configfs.
machine # [    6.490563] systemd[1]: Condition check resulted in /dev/ttyAMA0 being skipped.
machine # [    6.492433] systemd[1]: Condition check resulted in /dev/hvc0 being skipped.
machine # [    6.535441] systemd[1]: Starting Create Static Device Nodes in /dev...
machine # [    6.539641] systemd[1]: Finished Load/Save OS Random Seed.
machine # [    6.558662] systemd[1]: Finished Flush Journal to Persistent Storage.
machine # [    6.584706] systemd[1]: Finished Apply Kernel Variables.
machine # [    6.556768] (udev-worker)[417]: eth1: Config file /etc/systemd/network/40-eth1.link is applied to device based on potentially unpredictable interface name.
machine # [    6.560709] (udev-worker)[417]: Network interface NamePolicy= disabled on kernel command line.
machine # [    6.564801] (udev-worker)[409]: Network interface NamePolicy= disabled on kernel command line.
machine # [    6.602298] systemd[1]: Finished Create Static Device Nodes in /dev.
machine # [    6.603000] systemd[1]: Reached target Preparation for Local File Systems.
machine # [    6.606087] systemd[1]: Reached target Local File Systems.
machine # [    6.617966] systemd[1]: Starting Create Volatile Files and Directories...
machine # [    6.622554] systemd[1]: Starting Rule-based Manager for Device Events and Files...
machine # [    6.676358] systemd[1]: Condition check resulted in Virtio network device being skipped.
machine # [    6.714229] mousedev: PS/2 mouse device common for all mice
machine # [    6.744457] systemd[1]: Finished Create Volatile Files and Directories.
machine # [    6.756554] systemd-udevd[354]: Using default interface naming scheme 'v255'.
machine # [    6.759965] systemd[1]: Starting Rebuild Journal Catalog...
machine # [    6.766060] systemd[1]: Starting Userspace Out-Of-Memory (OOM) Killer...
machine # [    6.771550] systemd[1]: Starting Record System Boot/Shutdown in UTMP...
machine # [    6.968877] systemd[1]: Started Rule-based Manager for Device Events and Files.
machine # [    7.008944] systemd[1]: Finished Record System Boot/Shutdown in UTMP.
machine # [    7.018506] systemd-oomd[383]: No swap; memory pressure usage will be degraded
machine # [    7.020266] systemd[1]: Started Userspace Out-Of-Memory (OOM) Killer.
machine # [    7.052803] systemd[1]: Finished Rebuild Journal Catalog.
machine # [    7.056205] systemd[1]: suid-sgid-wrappers.service: Deactivated successfully.
machine # [    7.065596] systemd[1]: Finished Create SUID/SGID Wrappers.
machine # [    7.080632] systemd[1]: Starting Load Kernel Module configfs...
machine # [    7.088530] systemd[1]: Starting Update is Completed...
machine # [    7.108618] systemd[1]: Finished Firewall.
machine # [    7.143654] systemd[1]: modprobe@configfs.service: Deactivated successfully.
machine # [    7.152990] systemd[1]: Finished Load Kernel Module configfs.
machine # [    7.154095] input: QEMU Virtio Keyboard as /devices/platform/4010000000.pcie/pci0000:00/0000:00:08.0/virtio7/input/input3
machine # [    7.197616] systemd[1]: Finished Update is Completed.
machine # [    7.199202] systemd[1]: Condition check resulted in /dev/hvc0 being skipped.
machine # [    7.223618] systemd[1]: Condition check resulted in /dev/ttyAMA0 being skipped.
machine # [    7.272125] rg0kbjqdqdqziqs2aj458mwkxnbfxk57-mount-pstore.sh[262]: Persistent Storage backend was not registered in time.
machine # [    7.308245] (udev-worker)[411]: eth1: Config file /etc/systemd/network/40-eth1.link is applied to device based on potentially unpredictable interface name.
machine # [    7.311024] (udev-worker)[411]: Network interface NamePolicy= disabled on kernel command line.
machine # [    7.320454] (udev-worker)[425]: Network interface NamePolicy= disabled on kernel command line.
machine # [    7.288880] systemd[1]: Finished mount-pstore.service.
machine # [    7.289403] systemd[1]: Platform Persistent Storage Archival was skipped because of an unmet condition check (ConditionDirectoryNotEmpty=/sys/fs/pstore).
machine # [    7.290331] systemd[1]: Reached target System Initialization.
machine # [    7.294527] systemd[1]: Started logrotate.timer.
machine # [    7.296162] systemd[1]: Started Daily Cleanup of Temporary Directories.
machine # [    7.296816] systemd[1]: Reached target Timer Units.
machine # [    7.298689] systemd[1]: Listening on D-Bus System Message Bus Socket.
machine # [    7.301632] systemd[1]: Listening on Nix Daemon Socket.
machine # [    7.302446] systemd[1]: Reached target Socket Units.
machine # [    7.303514] systemd[1]: Reached target Basic System.
machine # [    7.304866] systemd[1]: Starting Kernel Auditing...
machine # [    7.308667] systemd[1]: Started backdoor.service.
machine # [    7.313818] systemd[1]: Starting DHCP Client...
machine # [    7.321747] systemd[1]: Starting Logrotate configuration check...
machine # [    7.326382] systemd[1]: Starting Name Service Cache Daemon (nsncd)...
machine # [    7.350737] systemd[1]: Started Reset console on configuration changes.
machine # [    7.361291] [drm] pci: virtio-gpu-pci detected at 0000:00:09.0
machine # [    7.361759] [drm] features: -virgl +edid -resource_blob -host_visible
machine # [    7.361760] [drm] features: -context_init
machine # [    7.362779] [drm] number of scanouts: 1
machine # [    7.363016] [drm] number of cap sets: 0
machine # [    7.373214] systemd[1]: Starting resolvconf update...
machine # [    7.398922] [drm] Initialized virtio_gpu 0.1.0 0 for 0000:00:09.0 on minor 0
machine # [    7.439593] mousedev: PS/2 mouse device common for all mice
machine # [    7.436490] systemd[1]: Condition check resulted in Virtio network device being skipped.
machine # [    7.448831] fbcon: Deferring console take-over
machine # [    7.449150] virtio-pci 0000:00:09.0: [drm] fb0: virtio_gpudrmfb frame buffer device
machine # [    7.437158] dhcpcd[510]: dhcpcd-10.0.6 starting
machine # [    7.459511] systemd[1]: Starting D-Bus System Message Bus...
machine # [    7.461996] d2a1h03qp2cia9k84q3qsapjpqzyms3z-audit-disable[520]: No rules
machine # [    7.471765] dhcpcd[521]: dev: loaded udev
machine # connecting to host...
machine # [    7.478240] systemd[1]: Finished Kernel Auditing.
machine # [    7.499799] logrotate[511]: warning: logrotate in debug mode does nothing except printing debug messages!  Consider using verbose mode (-v) instead if this is not what you want.
machine # [    7.513706] logrotate[511]: reading config file /nix/store/z0dfq1vs2wfpngzxyxhsw17w77x1sq0m-logrotate.conf[    7.526632] 8021q: 802.1Q VLAN Support v1.8
machine # 
machine: Guest shell says: b'Spawning backdoor root shell...\n'
machine: connected to guest root shell
machine: (connecting took 7.86 seconds)
(finished: waiting for the VM to finish booting, in 8.38 seconds)
machine # [    7.530383] logrotate[511]: note: 'monthly' overrides previously specified 'weekly'
machine # [    7.536161] logrotate[511]: Reading state from file: /var/lib/logrotate.status
machine # [    7.547125] logrotate[511]: state file /var/lib/logrotate.status does not exist
machine # [    7.550294] logrotate[511]: Allocating hash table for state file, size 64 entries
machine # [    7.550747] logrotate[511]: Handling 2 logs
machine # [    7.554002] logrotate[511]: rotating pattern: "/var/log/btmp"  monthly (1 rotations)
machine # [    7.554530] logrotate[511]: empty log files are not rotated, only log files >= 1048576 bytes are rotated, old logs are removed
machine # [    7.555197] logrotate[511]: considering log /var/log/btmp
machine # [    7.555525] logrotate[511]: Creating new state
machine # [    7.560676] logrotate[511]:   Now: 2024-02-26 11:27
machine # [    7.565736] logrotate[511]:   Last rotated at 2024-02-26 11:00
machine # [    7.577814] logrotate[511]:   log does not need rotating (log has already been rotated)
machine # [    7.580233] logrotate[511]: rotating pattern: "/var/log/wtmp"  monthly (1 rotations)
machine # [    7.581650] logrotate[511]: empty log files are not rotated, only log files >= 1048576 bytes are rotated, old logs are removed
machine # [    7.587775] logrotate[511]: considering log /var/log/wtmp
machine # [    7.598293] logrotate[511]: Creating new state
machine # [    7.607623] logrotate[511]:   Now: 2024-02-26 11:27
machine # [    7.608428] logrotate[511]:   Last rotated at 2024-02-26 11:00
machine # [    7.608791] logrotate[511]:   log does not need rotating (log has already been rotated)
machine # [    7.609388] systemd[1]: Finished Logrotate configuration check.
machine # [    7.621410] nsncd[512]: Feb 26 11:27:44.572 INFO started, config: Config { ignored_request_types: {}, worker_count: 8, handoff_timeout: 3s }, path: "/var/run/nscd/socket"
machine # [    7.636181] systemd[1]: Started Name Service Cache Daemon (nsncd).
machine # [    7.639224] systemd[1]: Reached target Host and Network Name Lookups.
machine # [    7.640983] systemd[1]: Reached target User and Group Name Lookups.
machine # [    7.655510] systemd[1]: Starting User Login Management...
machine # [    7.676982] systemd[1]: Listening on Load/Save RF Kill Switch Status /dev/rfkill Watch.
machine # [    7.705109] systemd[1]: Starting Virtual Console Setup...
machine # [    7.787143] resolvconf[576]: /nix/store/nf496br6afv9q2n0lxjajm1j3v3khwcc-openresolv-3.13.2/libexec/resolvconf/libc: line 246: /etc/resolv.conf: Read-only file system
machine # [    7.830163] cfg80211: Loading compiled-in X.509 certificates for regulatory database
(finished: must succeed: findmnt --kernel --type overlay /etc, in 8.67 seconds)
(finished: subtest: /etc is mounted as an overlay, in 8.67 seconds)
subtest: switching to the same generation
machine: must succeed: /run/current-system/bin/switch-to-configuration test
machine # [    7.841405] systemd[1]: Stopped target Host and Network Name Lookups.
machine # [    7.844904] dbus-daemon[517]: dbus[517]: Unknown username "systemd-timesync" in message bus configuration file
machine # [    7.888443] input: QEMU Virtio Keyboard as /devices/platform/4010000000.pcie/pci0000:00/0000:00:08.0/virtio7/input/input3
machine # [    7.849462] systemd[1]: Stopping Host and Network Name Lookups...
machine # [    7.853965] systemd[1]: Stopped target User and Group Name Lookups.
machine # [    7.854454] systemd[1]: Stopping User and Group Name Lookups...
machine # [    7.854861] systemd[1]: Stopping Name Service Cache Daemon (nsncd)...
machine # [    7.861257] systemd[1]: nscd.service: Deactivated successfully.
machine # [    7.869064] systemd[1]: Stopped Name Service Cache Daemon (nsncd).
machine # [    7.883352] Loaded X.509 cert 'sforshee: 00b28ddf47aef9cea7'
machine # [    7.883914] Loaded X.509 cert 'wens: 61c038651aabdcf94bd0ac7ff06c7248db18c600'
machine # [    7.916601] systemd[1]: Finished Firewall.
machine # [    7.890680] platform regulatory.0: Direct firmware load for regulatory.db failed with error -2
machine # [    7.891424] cfg80211: failed to load regulatory.db
machine # [    7.912419] systemd[1]: Starting Name Service Cache Daemon (nsncd)...
machine # [    7.954552] systemd-logind[547]: New seat seat0.
machine # [    7.965195] systemd-logind[547]: Watching system buttons on /dev/input/event3 (QEMU Virtio Keyboard)
machine # [    7.968713] systemd-logind[547]: Watching system buttons on /dev/input/event1 (QEMU QEMU USB Keyboard)
machine # [    7.977089] systemd-logind[547]: Watching system buttons on /dev/input/event0 (gpio-keys)
machine # [    7.985178] systemd[1]: Started D-Bus System Message Bus.
machine # [    7.996677] systemd[1]: Started User Login Management.
machine # [    8.005800] systemd[1]: Finished resolvconf update.
machine # [    8.050991] [drm] pci: virtio-gpu-pci detected at 0000:00:09.0
machine # [    8.051431] [drm] features: -virgl +edid -resource_blob -host_visible
machine # [    8.051432] [drm] features: -context_init
machine # [    8.015528] dbus-daemon[517]: [system] Successfully activated service 'org.freedesktop.systemd1'
machine # [    8.020638] systemd[1]: Reached target Preparation for Network.
machine # [    8.029164] systemd[1]: Starting Address configuration of eth1...
machine # [    8.085889] [drm] number of scanouts: 1
machine # [    8.083704] rg0kbjqdqdqziqs2aj458mwkxnbfxk57-mount-pstore.sh[271]: Persistent Storage backend was not registered in time.[    8.093486] [drm] number of cap sets: 0
machine # 
machine # [    8.055082] systemd[1]: Started Name Service Cache Daemon (nsncd).
machine # [    8.098642] [drm] Initialized virtio_gpu 0.1.0 0 for 0000:00:09.0 on minor 0
machine # [    8.097083] systemd[1]: Finished mount-pstore.service.
machine # [    8.097596] systemd[1]: Platform Persistent Storage Archival was skipped because of an unmet condition check (ConditionDirectoryNotEmpty=/sys/fs/pstore).
machine # [    8.098603] systemd[1]: Reached target System Initialization.
machine # [    8.058768] nsncd[592]: Feb 26 11:27:45.009 INFO started, config: Config { ignored_request_types: {}, worker_count: 8, handoff_timeout: 3s }, path: "/var/run/nscd/socket"
machine # [    8.065866] systemd[1]: Reached target Host and Network Name Lookups.
machine # [    8.104384] systemd[1]: Started logrotate.timer.
machine # [    8.105447] systemd[1]: Started Daily Cleanup of Temporary Directories.
machine # [    8.107047] systemd[1]: Reached target Timer Units.
machine # [    8.067442] systemd[1]: Reached target User and Group Name Lookups.
machine # [    8.107596] systemd[1]: Listening on D-Bus System Message Bus Socket.
machine # [    8.111168] systemd[1]: Listening on Nix Daemon Socket.
machine # [    8.112236] systemd[1]: Reached target Socket Units.
machine # [    8.113829] systemd[1]: Reached target Basic System.
machine # [    8.116150] systemd[1]: Starting Kernel Auditing...
machine # [    8.117820] systemd[1]: Started backdoor.service.
machine # [    8.126641] fbcon: Deferring console take-over
machine # [    8.129379] virtio-pci 0000:00:09.0: [drm] fb0: virtio_gpudrmfb frame buffer device
machine # [    8.122338] systemd[1]: Starting DHCP Client...
machine # [    8.132921] systemd[1]: Starting Logrotate configuration check...
machine # [    8.152896] systemd[1]: Starting Name Service Cache Daemon (nsncd)...
machine # [    8.162678] systemd[1]: Started Reset console on configuration changes.
machine # [    8.169580] systemd[1]: Starting resolvconf update...
machine # [    8.172533] dhcpcd[528]: dhcpcd-10.0.6 starting
machine # [    8.150602] 8021q: adding VLAN 0 to HW filter on device eth0
machine # [    8.147200] dhcpcd[521]: eth0: waiting for carrier
machine # [    8.149476] dhcpcd[521]: eth0: carrier acquired
machine # [    8.188858] dhcpcd[535]: dev: loaded udev
machine # [    8.164629] dhcpcd[521]: DUID 00:01:00:01:2d:6f:32:31:52:54:00:12:34:56
machine # [    8.165717] dhcpcd[521]: eth0: IAID 00:12:34:56
machine # [    8.166510] dhcpcd[521]: eth0: adding address fe80::5054:ff:fe12:3456
machine # [    8.216461] d2a1h03qp2cia9k84q3qsapjpqzyms3z-audit-disable[539]: No rules
machine # [    8.229111] 8021q: 802.1Q VLAN Support v1.8
machine # [    8.191987] 8021q: adding VLAN 0 to HW filter on device eth1
machine # [    8.235247] systemd[1]: Starting D-Bus System Message Bus...
machine # [    8.209674] network-addresses-eth1-start[602]: adding address 192.168.1.1/24... done
machine # [    8.252431] logrotate[529]: warning: logrotate in debug mode does nothing except printing debug messages!  Consider using verbose mode (-v) instead if this is not what you want.
machine # [    8.259270] logrotate[529]: reading config file /nix/store/z0dfq1vs2wfpngzxyxhsw17w77x1sq0m-logrotate.conf
machine # connecting to host...
machine # [    8.265361] logrotate[529]: note: 'monthly' overrides previously specified 'weekly'
machine # [    8.268405] logrotate[529]: Reading state from file: /var/lib/logrotate.status
machine # [    8.271012] logrotate[529]: state file /var/lib/logrotate.status does not exist
machine # [    8.271557] logrotate[529]: Allocating hash table for state file, size 64 entries
machine # [    8.280081] logrotate[529]: Handling 2 logs
machine # [    8.250365] systemd[1]: Finished Address configuration of eth1.
machine # [    8.292194] logrotate[529]: rotating pattern: "/var/log/btmp"  monthly (1 rotations)
machine # [    8.297411] logrotate[529]: empty log files are not rotated, only log files >= 1048576 bytes are rotated, old logs are removed
machine # [    8.298139] logrotate[529]: considering log /var/log/btmp
machine # [    8.298507] logrotate[529]: Creating new state
machine # [    8.298829] logrotate[529]:   Now: 2024-02-26 11:27
machine # [    8.299165] logrotate[529]:   Last rotated at 2024-02-26 11:00
machine # [    8.270026] systemd[1]: Starting Networking Setup...
machine # [    8.299561] logrotate[529]:   log does not need rotating (log has already been rotated)
machine # [    8.309094] logrotate[529]: rotating pattern: "/var/log/wtmp"  monthly (1 rotations)
machine # [    8.315792] logrotate[529]: empty log files are not rotated, only log files >= 1048576 bytes are rotated, old logs are removed
machine # [    8.320493] logrotate[529]: considering log /var/log/wtmp
machine # [    8.322116] logrotate[529]: Creating new state
machine # [    8.325248] logrotate[529]:   Now: 2024-02-26 11:27
machine: Guest shell says: b'Spawning backdoor root shell...\n'
machine: connected to guest root shell
machine # [    8.329902] logrotate[529]:   Last rotated at 2024-02-26 11:00
machine # [    8.333815] logrotate[529]:   log does not need rotating (log has already been rotated)
machine # [    8.334832] systemd[1]: Finished Kernel Auditing.
machine # [    8.338472] nsncd[530]: Feb 26 11:27:45.275 INFO started, config: Config { ignored_request_types: {}, worker_count: 8, handoff_timeout: 3s }, path: "/var/run/nscd/socket"
machine # [    8.339496] systemd[1]: Finished Logrotate configuration check.
machine: (connecting took 8.70 seconds)
(finished: waiting for the VM to finish booting, in 9.84 seconds)
machine # [    8.346061] systemd[1]: Started Name Service Cache Daemon (nsncd).
machine # [    8.363574] systemd[1]: Reached target Host and Network Name Lookups.
machine # [    8.372871] systemd[1]: Reached target User and Group Name Lookups.
machine # [    8.373357] systemd[1]: Listening on Load/Save RF Kill Switch Status /dev/rfkill Watch.
machine # [    8.348633] dhcpcd[521]: eth0: soliciting an IPv6 router
machine # [    8.389758] systemd[1]: Starting User Login Management...
machine # [    8.401804] cfg80211: Loading compiled-in X.509 certificates for regulatory database
machine # [    8.422975] systemd[1]: Starting Virtual Console Setup...
machine # [    8.431731] network-setup-start[656]: /nix/store/nf496br6afv9q2n0lxjajm1j3v3khwcc-openresolv-3.13.2/libexec/resolvconf/libc: line 246: /etc/resolv.conf: Read-only file system
machine # [    8.465198] systemd[1]: Stopped target Host and Network Name Lookups.
machine # [    8.465806] systemd[1]: Stopping Host and Network Name Lookups...
machine # [    8.470528] systemd[1]: Stopped target User and Group Name Lookups.
machine # [    8.472963] systemd[1]: Stopping User and Group Name Lookups...
machine # [    8.475636] systemd[1]: Stopping Name Service Cache Daemon (nsncd)...
machine # [    8.480522] systemd[1]: nscd.service: Deactivated successfully.
machine # [    8.494888] systemd[1]: Stopped Name Service Cache Daemon (nsncd).
machine # [    8.522515] systemd[1]: Starting Name Service Cache Daemon (nsncd)...
machine # [    8.559618] systemd[1]: Finished Networking Setup.
machine # [    8.576817] systemd[1]: Starting Extra networking commands....
machine # [    8.593041] systemd[1]: Finished Virtual Console Setup.
machine # [    8.612485] nsncd[666]: Feb 26 11:27:45.557 INFO started, config: Config { ignored_request_types: {}, worker_count: 8, handoff_timeout: 3s }, path: "/var/run/nscd/socket"
machine # [    8.616271] systemd[1]: Started Name Service Cache Daemon (nsncd).
machine # [    8.618355] systemd[1]: Reached target Host and Network Name Lookups.
machine # [    8.620101] systemd[1]: Reached target User and Group Name Lookups.
machine # [    8.644412] systemd[1]: Finished Extra networking commands..
machine # [    8.647985] systemd[1]: Reached target Network.
machine # [    8.661051] systemd[1]: Starting Permit User Sessions...
machine # [    8.728402] systemd[1]: Finished Permit User Sessions.
machine # [    8.742170] systemd[1]: Started Getty on tty1.
machine # [    8.743676] systemd[1]: Reached target Login Prompts.
machine # [    8.857611] Loaded X.509 cert 'sforshee: 00b28ddf47aef9cea7'
machine # [    8.863027] Loaded X.509 cert 'wens: 61c038651aabdcf94bd0ac7ff06c7248db18c600'
machine # [    8.922385] platform regulatory.0: Direct firmware load for regulatory.db failed with error -2
machine # [    8.922922] cfg80211: failed to load regulatory.db
machine # [    8.956616] systemd[1]: Stopped target Host and Network Name Lookups.
machine # [    8.964699] systemd[1]: Stopping Host and Network Name Lookups...
machine # [    8.965167] systemd[1]: Stopped target User and Group Name Lookups.
machine # [    8.965564] systemd[1]: Stopping User and Group Name Lookups...
machine # [    8.966612] systemd[1]: Stopping Name Service Cache Daemon (nsncd)...
machine # [    9.007064] systemd[1]: nscd.service: Deactivated successfully.
machine # [    9.017178] systemd[1]: Stopped Name Service Cache Daemon (nsncd).
machine # [    9.065569] systemd[1]: Starting Name Service Cache Daemon (nsncd)...
machine # [    9.103217] systemd-logind[564]: New seat seat0.
machine # [    9.109823] systemd-logind[564]: Watching system buttons on /dev/input/event3 (QEMU Virtio Keyboard)
machine # [    9.125515] systemd-logind[564]: Watching system buttons on /dev/input/event1 (QEMU QEMU USB Keyboard)
machine # [    9.131614] systemd-logind[564]: Watching system buttons on /dev/input/event0 (gpio-keys)
machine # [    9.132350] systemd[1]: Started User Login Management.
machine # [    9.266477] nixos[580]: switching to system configuration /nix/store/j2f93l94vajlzi2z8x83znb0iy23prry-nixos-system-machine-24.05pre-git
machine # [    9.292237] systemd[1]: Stopped target Local File Systems.
machine # [    9.292788] systemd[1]: Stopped target Remote File Systems.
machine # activating the configuration...
machine # [    9.430677] systemd[1]: Finished resolvconf update.
machine # [    9.431160] systemd[1]: Reached target Preparation for Network.
(finished: must succeed: findmnt --kernel --type overlay /etc, in 10.94 seconds)
(finished: subtest: /etc is mounted as an overlay, in 10.94 seconds)
subtest: switching to the same generation
machine: must succeed: /run/current-system/bin/switch-to-configuration test
machine # [    9.453569] nsncd[602]: Feb 26 11:27:46.384 INFO started, config: Config { ignored_request_types: {}, worker_count: 8, handoff_timeout: 3s }, path: "/var/run/nscd/socket"
machine # [    9.458586] dbus-daemon[540]: dbus[540]: Unknown username "systemd-timesync" in message bus configuration file
machine # [    9.463577] systemd[1]: Starting Address configuration of eth1...
machine # [    9.470540] systemd[1]: Started Name Service Cache Daemon (nsncd).
machine # [    9.475708] systemd[1]: Reached target Host and Network Name Lookups.
machine # [    9.478570] systemd[1]: Reached target User and Group Name Lookups.
machine # [    9.533046] dhcpcd[521]: eth0: soliciting a DHCP lease
machine # [    9.540718] dhcpcd[521]: eth0: offered 10.0.2.15 from 10.0.2.2
machine # [    9.542153] dhcpcd[521]: eth0: leased 10.0.2.15 for 86400 seconds
machine # [    9.542930] dhcpcd[521]: eth0: adding route to 10.0.2.0/24
machine # [    9.543751] dhcpcd[521]: eth0: adding default route via 10.0.2.2
machine # [    9.587305] systemd[1]: Reloading requested from client PID 738 ('systemctl') (unit backdoor.service)...
machine # [    9.588686] systemd[1]: Reloading...
machine # [    9.674296] 8021q: adding VLAN 0 to HW filter on device eth0
machine # [    9.673831] dhcpcd[535]: eth0: waiting for carrier
machine # [    9.678731] dhcpcd[535]: eth0: carrier acquired
machine # [    9.655724] dhcpcd[787]: /nix/store/nf496br6afv9q2n0lxjajm1j3v3khwcc-openresolv-3.13.2/libexec/resolvconf/libc: line 246: /etc/resolv.conf: Read-only file system
machine # [    9.740345] systemd[1]: Started D-Bus System Message Bus.
machine # [    9.740824] dhcpcd[535]: DUID 00:01:00:01:2d:6f:32:32:52:54:00:12:34:56
machine # [    9.741237] dhcpcd[535]: eth0: IAID 00:12:34:56
machine # [    9.741522] dhcpcd[535]: eth0: adding address fe80::5054:ff:fe12:3456
machine # [    9.752872] dbus-daemon[540]: [system] Successfully activated service 'org.freedesktop.systemd1'
machine # [    9.808908] 8021q: adding VLAN 0 to HW filter on device eth1
machine # [    9.849954] network-addresses-eth1-start[615]: adding address 192.168.1.1/24... done
machine # [    9.908713] systemd[1]: Finished Address configuration of eth1.
machine # [    9.929087] systemd[1]: Starting Networking Setup...
machine # [   10.172095] systemd[1]: Reloading finished in 581 ms.
machine # [   10.209995] systemd[1]: Finished Networking Setup.
machine # [   10.221041] systemd[1]: Starting Extra networking commands....
machine # [   10.208760] systemd[1]: Stopped target Host and Network Name Lookups.
machine # [   10.217923] systemd[1]: Stopping Host and Network Name Lookups...
machine # [   10.218422] systemd[1]: Stopped target User and Group Name Lookups.
machine # [   10.218880] systemd[1]: Stopping User and Group Name Lookups...
machine # [   10.219300] systemd[1]: Stopping Name Service Cache Daemon (nsncd)...
machine # [   10.219771] systemd[1]: nscd.service: Deactivated successfully.
machine # [   10.230656] systemd[1]: Stopped Name Service Cache Daemon (nsncd).
machine # [   10.261003] systemd[1]: Starting Name Service Cache Daemon (nsncd)...
machine # [   10.300389] systemd[1]: Finished Extra networking commands..
machine # [   10.301475] systemd[1]: Reached target Network.
machine # restarting sysinit-reactivation.target
machine # [   10.320688] systemd[1]: Starting Permit User Sessions...
machine # [   10.324565] dhcpcd[806]: Failed to reload-or-try-restart ntpd.service: Unit ntpd.service not found.
machine # [   10.337673] nsncd[801]: Feb 26 11:27:47.285 INFO started, config: Config { ignored_request_types: {}, worker_count: 8, handoff_timeout: 3s }, path: "/var/run/nscd/socket"
machine # [   10.338819] systemd[1]: Starting Re-setup tmpfiles on a system that is already running....
machine # [   10.339414] systemd[1]: Started Name Service Cache Daemon (nsncd).
machine # [   10.373759] systemd[1]: Finished Permit User Sessions.
machine # [   10.342885] dhcpcd[806]: Failed to reload-or-try-restart openntpd.service: Unit openntpd.service not found.
machine # [   10.344983] dhcpcd[806]: Failed to reload-or-try-restart chronyd.service: Unit chronyd.service not found.
machine # [   10.348811] dhcpcd[806]: Failed to reload-or-try-restart ntpd-rs.service: Unit ntpd-rs.service not found.
machine # [   10.349536] systemd[1]: Reached target Host and Network Name Lookups.
machine # [   10.353299] systemd[1]: Reached target User and Group Name Lookups.
machine # [   10.353876] dhcpcd[521]: eth0: Router Advertisement from fe80::2
machine # [   10.354320] systemd[1]: Started DHCP Client.
machine # [   10.354649] dhcpcd[521]: eth0: adding address fec0::5054:ff:fe12:3456/64
machine # [   10.388829] systemd[1]: Started Getty on tty1.
machine # [   10.355160] dhcpcd[521]: eth0: adding route to fec0::/64
machine # [   10.355560] dhcpcd[521]: eth0: adding default route via fe80::2
machine # [   10.359180] systemd[1]: Reached target Network is Online.
machine # [   10.393558] systemd[1]: Reached target Login Prompts.
machine # [   10.359742] systemd[1]: Reached target Multi-User System.
machine # [   10.407296] systemd[1]: Finished Virtual Console Setup.
machine # [   10.454518] systemd-tmpfiles[808]: /etc/tmpfiles.d/journal-nocow.conf:26: Failed to resolve specifier: uninitialized /etc/ detected, skipping.
machine # [   10.455535] systemd-tmpfiles[808]: All rules containing unresolvable specifiers will be skipped.
machine # [   10.501119] systemd-tmpfiles[808]: Failed to create symlink '/etc/mtab': Read-only file system
machine # [   10.503189] systemd-tmpfiles[808]: Failed to create file /etc/NIXOS: Read-only file system
machine # [   10.533277] systemd[1]: Finished Re-setup tmpfiles on a system that is already running..
machine # [   10.535452] systemd[1]: Reached target Reactivate sysinit units.
machine # [   10.551123] systemd[1]: Startup finished in 628ms (kernel) + 2.363s (initrd) + 7.556s (userspace) = 10.548s.
machine # [   10.571395] fbcon: Taking over console
machine # [   10.571907] Console: switching to colour frame buffer device 160x50
machine # [   10.596861] systemd[1]: Reached target Local File Systems.
machine # [   10.604407] systemd[1]: Reached target Remote File Systems.
machine # [   10.659678] dhcpcd[535]: eth0: soliciting an IPv6 router
machine # [   10.629563] systemd[1]: Starting Load Kernel Module efi_pstore...
machine # [   10.638891] systemd[1]: Starting Create SUID/SGID Wrappers...
machine # [   10.687287] systemd[1]: modprobe@efi_pstore.service: Deactivated successfully.
machine # [   10.701756] systemd[1]: Finished Load Kernel Module efi_pstore.
machine # [   10.703612] systemd[1]: Platform Persistent Storage Archival was skipped because of an unmet condition check (ConditionDirectoryNotEmpty=/sys/fs/pstore).
machine # [   10.707009] systemd[1]: systemd-vconsole-setup.service: Deactivated successfully.
machine # [   10.710106] systemd[1]: Stopped Virtual Console Setup.
machine # [   10.710553] systemd[1]: Stopping Virtual Console Setup...
machine # [   10.727047] systemd[1]: Starting Virtual Console Setup...
machine # [   11.044941] nixos[627]: switching to system configuration /nix/store/r1bq4zv4jpiyb8l5ygq1jyyj514rdi4c-nixos-system-machine-24.05pre-git
machine # [   11.067505] systemd[1]: Stopped target Local File Systems.
machine # [   11.070276] systemd[1]: Stopped target Remote File Systems.
machine # activating the configuration...
machine # [   11.088405] systemd[1]: Finished Virtual Console Setup.
machine # [   11.174792] systemd[1]: suid-sgid-wrappers.service: Deactivated successfully.
machine # [   11.184659] systemd[1]: Finished Create SUID/SGID Wrappers.
machine # [   11.246461] dhcpcd[535]: eth0: soliciting a DHCP lease
machine # [   11.257749] dhcpcd[535]: eth0: offered 10.0.2.15 from 10.0.2.2
machine # [   11.258295] dhcpcd[535]: eth0: leased 10.0.2.15 for 86400 seconds
machine # [   11.258718] dhcpcd[535]: eth0: adding route to 10.0.2.0/24
machine # [   11.259100] dhcpcd[535]: eth0: adding default route via 10.0.2.2
machine # the following new units were started: sysinit-reactivation.target, systemd-tmpfiles-resetup.service
machine # [   11.252337] nixos[580]: finished switching to system configuration /nix/store/j2f93l94vajlzi2z8x83znb0iy23prry-nixos-system-machine-24.05pre-git
(finished: must succeed: /run/current-system/bin/switch-to-configuration test, in 3.43 seconds)
(finished: subtest: switching to the same generation, in 3.43 seconds)
subtest: switching to a new generation
machine: must fail: stat /etc/newgen
machine # stat: cannot statx '/etc/newgen': No such file or directory
(finished: must fail: stat /etc/newgen, in 0.04 seconds)
machine: must succeed: /run/current-system/specialisation/new-generation/bin/switch-to-configuration switch
machine # [   11.409497] systemd[1]: Stopped target Host and Network Name Lookups.
machine # [   11.412959] systemd[1]: Stopping Host and Network Name Lookups...
machine # [   11.413711] systemd[1]: Stopped target User and Group Name Lookups.
machine # [   11.414291] systemd[1]: Stopping User and Group Name Lookups...
machine # [   11.415732] systemd[1]: Stopping Name Service Cache Daemon (nsncd)...
machine # [   11.418642] systemd[1]: nscd.service: Deactivated successfully.
machine # [   11.420166] systemd[1]: Stopped Name Service Cache Daemon (nsncd).
machine # [   11.436530] systemd[1]: Starting Name Service Cache Daemon (nsncd)...
machine # [   11.480516] dhcpcd[772]: Failed to reload-or-try-restart ntpd.service: Unit ntpd.service not found.
machine # [   11.486107] dhcpcd[772]: Failed to reload-or-try-restart openntpd.service: Unit openntpd.service not found.
machine # [   11.496242] dhcpcd[772]: Failed to reload-or-try-restart chronyd.service: Unit chronyd.service not found.
machine # [   11.500748] dhcpcd[772]: Failed to reload-or-try-restart ntpd-rs.service: Unit ntpd-rs.service not found.
machine # [   11.501540] systemd[1]: Started DHCP Client.
machine # [   11.506523] systemd[1]: Reached target Network is Online.
machine # [   11.514758] systemd[1]: Started Name Service Cache Daemon (nsncd).
machine # [   11.515337] systemd[1]: Reached target Multi-User System.
machine # [   11.515741] systemd[1]: Reached target Host and Network Name Lookups.
machine # [   11.522671] systemd[1]: Reached target User and Group Name Lookups.
machine # [   11.523204] dhcpcd[535]: eth0: Router Advertisement from fe80::2
machine # [   11.528371] nsncd[765]: Feb 26 11:27:48.459 INFO started, config: Config { ignored_request_types: {}, worker_count: 8, handoff_timeout: 3s }, path: "/var/run/nscd/socket"
machine # [   11.530190] systemd[1]: Startup finished in 638ms (kernel) + 3.646s (initrd) + 7.231s (userspace) = 11.517s.
machine # [   11.532277] dhcpcd[535]: eth0: adding address fec0::5054:ff:fe12:3456/64
machine # [   11.532827] dhcpcd[535]: eth0: adding route to fec0::/64
machine # [   11.534108] dhcpcd[535]: eth0: adding default route via fe80::2
machine # [   11.567903] fbcon: Taking over console
machine # [   11.568532] Console: switching to colour frame buffer device 160x50
machine # [   11.642114] systemd[1]: Reloading requested from client PID 803 ('systemctl') (unit backdoor.service)...
machine # [   11.643232] systemd[1]: Reloading...
machine # updating GRUB 2 menu...
machine # [   13.132168] systemd[1]: Reloading finished in 1486 ms.
machine # [   13.158334] systemd[1]: systemd-vconsole-setup.service: Deactivated successfully.
machine # [   13.160837] systemd[1]: Stopped Virtual Console Setup.
machine # [   13.161330] systemd[1]: Stopping Virtual Console Setup...
machine # [   13.175294] systemd[1]: Starting Virtual Console Setup...
machine # restarting sysinit-reactivation.target
machine # [   13.245517] systemd[1]: Starting Re-setup tmpfiles on a system that is already running....
machine # [   13.376894] systemd[1]: Finished Re-setup tmpfiles on a system that is already running..
machine # [   13.381163] systemd[1]: Reached target Reactivate sysinit units.
machine # [   13.407824] systemd[1]: Reached target Local File Systems.
machine # [   13.413317] systemd[1]: Reached target Remote File Systems.
machine # [   13.437744] systemd[1]: Starting Load Kernel Module efi_pstore...
machine # [   13.458365] systemd[1]: Starting Create SUID/SGID Wrappers...
machine # [   13.512637] systemd[1]: modprobe@efi_pstore.service: Deactivated successfully.
machine # [   13.524961] systemd[1]: Finished Load Kernel Module efi_pstore.
machine # [   13.536601] systemd[1]: Finished Virtual Console Setup.
machine # [   13.539361] systemd[1]: Platform Persistent Storage Archival was skipped because of an unmet condition check (ConditionDirectoryNotEmpty=/sys/fs/pstore).
machine # [   13.629401] nixos[900]: switching to system configuration /nix/store/sim1ziznqnsschsn8x9rphcnrz4559px-nixos-system-machine-24.05pre-git
machine # [   13.651756] systemd[1]: Stopped target Local File Systems.
machine # [   13.653922] systemd[1]: Stopped target Remote File Systems.
machine # activating the configuration...
machine # [   13.721836] loop1: detected capacity change from 0 to 72
machine # [   13.723096] erofs: (device loop1): mounted with root inode @ nid 36.
machine # Moving mount
machine # Mounting beneath top mount
machine # Invalid argument | move-mount.c: 546: main: mount_setattr
machine # [   13.764147] systemd[1]: etc.mount: Deactivated successfully.
machine # [   13.786551] systemd-udevd[349]: /nix/store/silmhfrd19qkna8dknyn2wn7pckp393a-systemd-255.2/lib/udev/rules.d/50-udev-default.rules:33 Unknown group 'tty', ignoring.
machine # [   13.788738] systemd-udevd[349]: /nix/store/silmhfrd19qkna8dknyn2wn7pckp393a-systemd-255.2/lib/udev/rules.d/50-udev-default.rules:34 Unknown group 'tty', ignoring.
machine # [   13.790188] systemd-udevd[349]: /nix/store/silmhfrd19qkna8dknyn2wn7pckp393a-systemd-255.2/lib/udev/rules.d/50-udev-default.rules:35 Unknown group 'tty', ignoring.
machine # [   13.791817] systemd-udevd[349]: /nix/store/silmhfrd19qkna8dknyn2wn7pckp393a-systemd-255.2/lib/udev/rules.d/50-udev-default.rules:36 Unknown group 'tty', ignoring.
machine # [   13.793604] systemd-udevd[349]: /nix/store/silmhfrd19qkna8dknyn2wn7pckp393a-systemd-255.2/lib/udev/rules.d/50-udev-default.rules:37 Unknown group 'tty', ignoring.
machine # [   13.795489] systemd-udevd[349]: /nix/store/silmhfrd19qkna8dknyn2wn7pckp393a-systemd-255.2/lib/udev/rules.d/50-udev-default.rules:38 Unknown group 'tty', ignoring.
machine # [   13.797044] systemd-udevd[349]: /nix/store/silmhfrd19qkna8dknyn2wn7pckp393a-systemd-255.2/lib/udev/rules.d/50-udev-default.rules:39 Unknown group 'tty', ignoring.
machine # [   13.804830] systemd-udevd[349]: /nix/store/silmhfrd19qkna8dknyn2wn7pckp393a-systemd-255.2/lib/udev/rules.d/50-udev-default.rules:40 Unknown group 'dialout', ignoring.
machine # [   13.806228] systemd-udevd[349]: /nix/store/silmhfrd19qkna8dknyn2wn7pckp393a-systemd-255.2/lib/udev/rules.d/50-udev-default.rules:42 Unknown group 'kmem', ignoring.
machine # [   13.808234] systemd-udevd[349]: /nix/store/silmhfrd19qkna8dknyn2wn7pckp393a-systemd-255.2/lib/udev/rules.d/50-udev-default.rules:44 Unknown group 'input', ignoring.
machine # [   13.809340] systemd-udevd[349]: /nix/store/silmhfrd19qkna8dknyn2wn7pckp393a-systemd-255.2/lib/udev/rules.d/50-udev-default.rules:47 Unknown group 'video', ignoring.
machine # [   13.810393] systemd-udevd[349]: /nix/store/silmhfrd19qkna8dknyn2wn7pckp393a-systemd-255.2/lib/udev/rules.d/50-udev-default.rules:48 Unknown group 'video', ignoring.
machine # [   13.811463] systemd-udevd[349]: /nix/store/silmhfrd19qkna8dknyn2wn7pckp393a-systemd-255.2/lib/udev/rules.d/50-udev-default.rules:49 Unknown group 'video', ignoring.
machine # [   13.813031] systemd-udevd[349]: /nix/store/silmhfrd19qkna8dknyn2wn7pckp393a-systemd-255.2/lib/udev/rules.d/50-udev-default.rules:50 Unknown group 'video', ignoring.
machine # [   13.814617] systemd-udevd[349]: /nix/store/silmhfrd19qkna8dknyn2wn7pckp393a-systemd-255.2/lib/udev/rules.d/50-udev-default.rules:51 Unknown group 'video', ignoring.
machine # [   13.816573] systemd-udevd[349]: /nix/store/silmhfrd19qkna8dknyn2wn7pckp393a-systemd-255.2/lib/udev/rules.d/50-udev-default.rules:52 Unknown group 'video', ignoring.
machine # [   13.818209] systemd-udevd[349]: /nix/store/silmhfrd19qkna8dknyn2wn7pckp393a-systemd-255.2/lib/udev/rules.d/50-udev-default.rules:54 Unknown group 'render', ignoring.
machine # [   13.819638] systemd-udevd[349]: /nix/store/silmhfrd19qkna8dknyn2wn7pckp393a-systemd-255.2/lib/udev/rules.d/50-udev-default.rules:55 Unknown group 'render', ignoring.
machine # [   13.821302] systemd-udevd[349]: /nix/store/silmhfrd19qkna8dknyn2wn7pckp393a-systemd-255.2/lib/udev/rules.d/50-udev-default.rules:56 Unknown group 'render', ignoring.
machine # [   13.823298] systemd-udevd[349]: /nix/store/silmhfrd19qkna8dknyn2wn7pckp393a-systemd-255.2/lib/udev/rules.d/50-udev-default.rules:58 Unknown group 'sgx', ignoring.
machine # [   13.825491] systemd-udevd[349]: /nix/store/silmhfrd19qkna8dknyn2wn7pckp393a-systemd-255.2/lib/udev/rules.d/50-udev-default.rules:59 Unknown group 'sgx', ignoring.
machine # [   13.826810] systemd-udevd[349]: /nix/store/silmhfrd19qkna8dknyn2wn7pckp393a-systemd-255.2/lib/udev/rules.d/50-udev-default.rules:65 Unknown group 'audio', ignoring.
machine # [   13.828127] systemd-udevd[349]: /nix/store/silmhfrd19qkna8dknyn2wn7pckp393a-systemd-255.2/lib/udev/rules.d/50-udev-default.rules:75 Unknown group 'audio', ignoring.
machine # [   13.830554] systemd-udevd[349]: /nix/store/silmhfrd19qkna8dknyn2wn7pckp393a-systemd-255.2/lib/udev/rules.d/50-udev-default.rules:76 Unknown group 'audio', ignoring.
machine # [   13.831896] systemd-udevd[349]: /nix/store/silmhfrd19qkna8dknyn2wn7pckp393a-systemd-255.2/lib/udev/rules.d/50-udev-default.rules:77 Unknown group 'video', ignoring.
machine # [   13.833954] systemd-udevd[349]: /nix/store/silmhfrd19qkna8dknyn2wn7pckp393a-systemd-255.2/lib/udev/rules.d/50-udev-default.rules:79 Unknown group 'lp', ignoring.
machine # [   13.835513] systemd-udevd[349]: /nix/store/silmhfrd19qkna8dknyn2wn7pckp393a-systemd-255.2/lib/udev/rules.d/50-udev-default.rules:80 Unknown group 'lp', ignoring.
machine # [   13.837229] systemd-udevd[349]: /nix/store/silmhfrd19qkna8dknyn2wn7pckp393a-systemd-255.2/lib/udev/rules.d/50-udev-default.rules:81 Unknown group 'lp', ignoring.
machine # [   13.838558] systemd-udevd[349]: /nix/store/silmhfrd19qkna8dknyn2wn7pckp393a-systemd-255.2/lib/udev/rules.d/50-udev-default.rules:82 Unknown group 'lp', ignoring.
machine # [   13.840169] systemd-udevd[349]: /nix/store/silmhfrd19qkna8dknyn2wn7pckp393a-systemd-255.2/lib/udev/rules.d/50-udev-default.rules:83 Unknown group 'lp', ignoring.
machine # [   13.841521] systemd-udevd[349]: /nix/store/silmhfrd19qkna8dknyn2wn7pckp393a-systemd-255.2/lib/udev/rules.d/50-udev-default.rules:84 Unknown group 'lp', ignoring.
machine # [   13.842990] systemd-udevd[349]: /nix/store/silmhfrd19qkna8dknyn2wn7pckp393a-systemd-255.2/lib/udev/rules.d/50-udev-default.rules:86 Unknown group 'disk', ignoring.
machine # [   13.845141] systemd-udevd[349]: /nix/store/silmhfrd19qkna8dknyn2wn7pckp393a-systemd-255.2/lib/udev/rules.d/50-udev-default.rules:87 Unknown group 'cdrom', ignoring.
machine # [   13.846211] systemd-udevd[349]: /nix/store/silmhfrd19qkna8dknyn2wn7pckp393a-systemd-255.2/lib/udev/rules.d/50-udev-default.rules:88 Unknown group 'cdrom', ignoring.
machine # [   13.847239] systemd-udevd[349]: /nix/store/silmhfrd19qkna8dknyn2wn7pckp393a-systemd-255.2/lib/udev/rules.d/50-udev-default.rules:89 Unknown group 'cdrom', ignoring.
machine # [   13.848422] systemd-udevd[349]: /nix/store/silmhfrd19qkna8dknyn2wn7pckp393a-systemd-255.2/lib/udev/rules.d/50-udev-default.rules:90 Unknown group 'cdrom', ignoring.
machine # [   13.850378] systemd-udevd[349]: /nix/store/silmhfrd19qkna8dknyn2wn7pckp393a-systemd-255.2/lib/udev/rules.d/50-udev-default.rules:91 Unknown group 'cdrom', ignoring.
machine # [   13.851742] systemd-udevd[349]: /nix/store/silmhfrd19qkna8dknyn2wn7pckp393a-systemd-255.2/lib/udev/rules.d/50-udev-default.rules:93 Unknown group 'tape', ignoring.
machine # [   13.853096] systemd-udevd[349]: /nix/store/silmhfrd19qkna8dknyn2wn7pckp393a-systemd-255.2/lib/udev/rules.d/50-udev-default.rules:94 Unknown group 'disk', ignoring.
machine # [   13.854315] systemd-udevd[349]: /nix/store/silmhfrd19qkna8dknyn2wn7pckp393a-systemd-255.2/lib/udev/rules.d/50-udev-default.rules:95 Unknown group 'disk', ignoring.
machine # [   13.855691] systemd-udevd[349]: /nix/store/silmhfrd19qkna8dknyn2wn7pckp393a-systemd-255.2/lib/udev/rules.d/50-udev-default.rules:96 Unknown group 'disk', ignoring.
machine # [   13.856990] systemd-udevd[349]: /nix/store/silmhfrd19qkna8dknyn2wn7pckp393a-systemd-255.2/lib/udev/rules.d/50-udev-default.rules:97 Unknown group 'disk', ignoring.
machine # [   13.858960] systemd-udevd[349]: /nix/store/silmhfrd19qkna8dknyn2wn7pckp393a-systemd-255.2/lib/udev/rules.d/50-udev-default.rules:98 Unknown group 'disk', ignoring.
machine # [   13.860420] systemd-udevd[349]: /nix/store/silmhfrd19qkna8dknyn2wn7pckp393a-systemd-255.2/lib/udev/rules.d/50-udev-default.rules:99 Unknown group 'disk', ignoring.
machine # [   13.861752] systemd-udevd[349]: /nix/store/silmhfrd19qkna8dknyn2wn7pckp393a-systemd-255.2/lib/udev/rules.d/50-udev-default.rules:100 Unknown group 'disk', ignoring.
machine # [   13.863577] systemd-udevd[349]: /nix/store/silmhfrd19qkna8dknyn2wn7pckp393a-systemd-255.2/lib/udev/rules.d/50-udev-default.rules:109 Unknown group 'kvm', ignoring.
machine # [   13.865018] systemd-udevd[349]: /nix/store/silmhfrd19qkna8dknyn2wn7pckp393a-systemd-255.2/lib/udev/rules.d/50-udev-default.rules:114 Unknown group 'kvm', ignoring.
machine # [   13.866656] systemd-udevd[349]: /nix/store/silmhfrd19qkna8dknyn2wn7pckp393a-systemd-255.2/lib/udev/rules.d/50-udev-default.rules:116 Unknown group 'kvm', ignoring.
machine # [   13.868864] systemd-udevd[349]: /nix/store/silmhfrd19qkna8dknyn2wn7pckp393a-systemd-255.2/lib/udev/rules.d/50-udev-default.rules:118 Unknown group 'kvm', ignoring.
machine # [   14.044093] systemd[1]: suid-sgid-wrappers.service: Deactivated successfully.
machine # [   14.053414] systemd[1]: Finished Create SUID/SGID Wrappers.
machine # the following new units were started: sysinit-reactivation.target, systemd-tmpfiles-resetup.service
machine # [   14.132348] nixos[627]: finished switching to system configuration /nix/store/r1bq4zv4jpiyb8l5ygq1jyyj514rdi4c-nixos-system-machine-24.05pre-git
(finished: must succeed: /run/current-system/bin/switch-to-configuration test, in 4.69 seconds)
(finished: subtest: switching to the same generation, in 4.69 seconds)
subtest: switching to a new generation
machine: must fail: stat /etc/newgen
machine # [   14.127409] systemd[1]: Reloading requested from client PID 966 ('systemctl') (unit backdoor.service)...
machine # [   14.128282] systemd[1]: Reloading...
machine # stat: cannot statx '/etc/newgen': No such file or directory
(finished: must fail: stat /etc/newgen, in 0.04 seconds)
machine: must succeed: echo -n 'mutable' > /etc/mutable
(finished: must succeed: echo -n 'mutable' > /etc/mutable, in 0.02 seconds)
machine: must succeed: /run/current-system/specialisation/new-generation/bin/switch-to-configuration switch
machine # [   14.311709] systemd[1]: Assertion 'close_nointr(fd) != -EBADF' failed at src/basic/fd-util.c:75, function safe_close(). Aborting.
machine # [   14.313325] systemd[1]: Caught <ABRT>, from our own process.
machine # [   14.339359] systemd-coredump[991]: Due to PID 1 having crashed coredump collection will now be turned off.
machine # [   14.384466] systemd-coredump[991]: Cannot resolve systemd-coredump user. Proceeding to dump core as root: No such process
machine # [   14.385539] nsncd[801]: Feb 26 11:27:51.339 ERRO error handling request, err: ENOENT: No such file or directory, request_type: GETPWBYNAME, thread: worker_6
machine # [   14.494695] systemd-coredump[991]: Process 990 (systemd) of user 0 dumped core.
machine # 
machine # Module libbz2.so.1 without build-id.
machine # Module libz.so.1 without build-id.
machine # Module libbpf.so.1 without build-id.
machine # Module libgpg-error.so.0 without build-id.
machine # Module libattr.so.1 without build-id.
machine # Module libzstd.so.1 without build-id.
machine # Module liblzma.so.5 without build-id.
machine # Module libpam.so.0 without build-id.
machine # Module liblz4.so.1 without build-id.
machine # Module libgcrypt.so.20 without build-id.
machine # Module libcrypt.so.2 without build-id.
machine # Module libcap.so.2 without build-id.
machine # Module libacl.so.1 without build-id.
machine # Module libseccomp.so.2 without build-id.
machine # Module libkmod.so.2 without build-id.
machine # Module libaudit.so.1 without build-id.
machine # Module libapparmor.so.1 without build-id.
machine # Module libsystemd-shared-255.so without build-id.
machine # Module libsystemd-core-255.so without build-id.
machine # Module systemd without build-id.
machine # Stack trace of thread 990:
machine # #0  0x0000ffffbad3bce8 syscall (libc.so.6 + 0xebce8)
machine # #1  0x0000ffffbaa0e590 propagate_signal (libsystemd-shared-255.so + 0x20e590)
machine # #2  0x0000aaaac1d20134 crash (systemd + 0x10134)
machine # #3  0x0000ffffbb12f7e0 n/a (linux-vdso.so.1 + 0x7e0)
machine # #4  0x0000ffffbb12f7e0 n/a (linux-vdso.so.1 + 0x7e0)
machine # #5  0x0000ffffbacd59ac __pthread_kill_implementation (libc.so.6 + 0x859ac)
machine # #6  0x0000ffffbb11d020 n/a (n/a + 0x0)
machine # ELF object binary architecture: AARCH64
machine # 
machine # [   14.523662] systemd[1]: Caught <ABRT>, dumped core as pid 990.
machine # updating GRUB 2 menu...
machine # [   14.837610] systemd[1]: Freezing execution.
machine # Reload daemon failed: Connection reset by peer
machine # restarting sysinit-reactivation.target
machine # [   16.011017] systemd-oomd[380]: Failed to connect to /run/systemd/io.systemd.ManagedOOM: Connection refused
machine # [   16.011941] systemd-oomd[380]: Failed to acquire varlink connection: Connection refused
machine # [   16.013076] systemd-oomd[380]: Event loop failed: Connection refused
machine # [   16.206754] nixos[923]: switching to system configuration /nix/store/gl9cqa4vslccnggfmf0cayq7arcnaqfy-nixos-system-machine-24.05pre-git
machine # [   16.226358] systemd[1]: Stopped target Local File Systems.
machine # [   16.230361] systemd[1]: Stopped target Remote File Systems.
machine # activating the configuration...
machine # [   16.460198] loop1: detected capacity change from 0 to 72
machine # [   16.461821] erofs: (device loop1): mounted with root inode @ nid 36.
machine # [   16.481825] overlayfs: upperdir is in-use as upperdir/workdir of another mount, accessing files from both mounts will result in undefined behavior.
machine # [   16.482729] overlayfs: workdir is in-use as upperdir/workdir of another mount, accessing files from both mounts will result in undefined behavior.
machine # Moving mount
machine # Mounting beneath top mount
machine # Invalid argument | move-mount.c: 546: main: mount_setattr
machine # [   16.492276] systemd[1]: etc.mount: Deactivated successfully.
machine # /nix/store/gl9cqa4vslccnggfmf0cayq7arcnaqfy-nixos-system-machine-24.05pre-git/activate: line 106: /etc/shadow: No such file or directory
machine # [   16.967531] systemd[1]: Reloading requested from client PID 989 ('systemctl') (unit backdoor.service)...
machine # [   16.968421] systemd[1]: Reloading...
machine # [   17.127972] systemd[1]: Assertion 'close_nointr(fd) != -EBADF' failed at src/basic/fd-util.c:75, function safe_close(). Aborting.
machine # [   17.129659] systemd[1]: Caught <ABRT>, from our own process.
machine # [   17.151261] systemd-coredump[1014]: Due to PID 1 having crashed coredump collection will now be turned off.
machine # [   17.187298] nsncd[765]: Feb 26 11:27:54.130 ERRO error handling request, err: ENOENT: No such file or directory, request_type: GETPWBYNAME, thread: worker_4
machine # [   17.188548] systemd-coredump[1014]: Cannot resolve systemd-coredump user. Proceeding to dump core as root: No such process
machine # [   17.275913] systemd-coredump[1014]: Process 1013 (systemd) of user 0 dumped core.
machine # 
machine # Module libbz2.so.1 without build-id.
machine # Module libz.so.1 without build-id.
machine # Module libbpf.so.1 without build-id.
machine # Module libgpg-error.so.0 without build-id.
machine # Module libattr.so.1 without build-id.
machine # Module libzstd.so.1 without build-id.
machine # Module liblzma.so.5 without build-id.
machine # Module libpam.so.0 without build-id.
machine # Module liblz4.so.1 without build-id.
machine # Module libgcrypt.so.20 without build-id.
machine # Module libcrypt.so.2 without build-id.
machine # Module libcap.so.2 without build-id.
machine # Module libacl.so.1 without build-id.
machine # Module libseccomp.so.2 without build-id.
machine # Module libkmod.so.2 without build-id.
machine # Module libaudit.so.1 without build-id.
machine # Module libapparmor.so.1 without build-id.
machine # Module libsystemd-shared-255.so without build-id.
machine # Module libsystemd-core-255.so without build-id.
machine # Module systemd without build-id.
machine # Stack trace of thread 1013:
machine # #0  0x0000ffff86b2bce8 syscall (libc.so.6 + 0xebce8)
machine # #1  0x0000ffff8640e590 propagate_signal (libsystemd-shared-255.so + 0x20e590)
machine # #2  0x0000aaaae0300134 crash (systemd + 0x10134)
machine # #3  0x0000ffff86c327e0 n/a (linux-vdso.so.1 + 0x7e0)
machine # #4  0x0000ffff86c327e0 n/a (linux-vdso.so.1 + 0x7e0)
machine # #5  0x0000ffff86ac59ac __pthread_kill_implementation (libc.so.6 + 0x859ac)
machine # #6  0x0000ffff86c20020 n/a (n/a + 0x0)
machine # ELF object binary architecture: AARCH64
machine # 
machine # Reload daemon failed: Connection reset by peer
machine # [   17.294478] systemd[1]: Caught <ABRT>, dumped core as pid 1013.
machine # [   17.295193] systemd[1]: Freezing execution.
machine # restarting sysinit-reactivation.target
machine # [   17.678584] systemd-oomd[383]: Failed to connect to /run/systemd/io.systemd.ManagedOOM: Connection refused
machine # [   17.679447] systemd-oomd[383]: Failed to acquire varlink connection: Connection refused
machine # [   17.680597] systemd-oomd[383]: Event loop failed: Connection refused
machine # [   18.923075] systemd-udevd[354]: /nix/store/silmhfrd19qkna8dknyn2wn7pckp393a-systemd-255.2/lib/udev/rules.d/50-udev-default.rules:33 Unknown group 'tty', ignoring.
machine # [   18.924405] systemd-udevd[354]: /nix/store/silmhfrd19qkna8dknyn2wn7pckp393a-systemd-255.2/lib/udev/rules.d/50-udev-default.rules:34 Unknown group 'tty', ignoring.
machine # [   18.925563] systemd-udevd[354]: /nix/store/silmhfrd19qkna8dknyn2wn7pckp393a-systemd-255.2/lib/udev/rules.d/50-udev-default.rules:35 Unknown group 'tty', ignoring.
machine # [   18.926962] systemd-udevd[354]: /nix/store/silmhfrd19qkna8dknyn2wn7pckp393a-systemd-255.2/lib/udev/rules.d/50-udev-default.rules:36 Unknown group 'tty', ignoring.
machine # [   18.928273] systemd-udevd[354]: /nix/store/silmhfrd19qkna8dknyn2wn7pckp393a-systemd-255.2/lib/udev/rules.d/50-udev-default.rules:37 Unknown group 'tty', ignoring.
machine # [   18.929684] systemd-udevd[354]: /nix/store/silmhfrd19qkna8dknyn2wn7pckp393a-systemd-255.2/lib/udev/rules.d/50-udev-default.rules:38 Unknown group 'tty', ignoring.
machine # [   18.930849] systemd-udevd[354]: /nix/store/silmhfrd19qkna8dknyn2wn7pckp393a-systemd-255.2/lib/udev/rules.d/50-udev-default.rules:39 Unknown group 'tty', ignoring.
machine # [   18.932257] systemd-udevd[354]: /nix/store/silmhfrd19qkna8dknyn2wn7pckp393a-systemd-255.2/lib/udev/rules.d/50-udev-default.rules:40 Unknown group 'dialout', ignoring.
machine # [   18.933421] systemd-udevd[354]: /nix/store/silmhfrd19qkna8dknyn2wn7pckp393a-systemd-255.2/lib/udev/rules.d/50-udev-default.rules:42 Unknown group 'kmem', ignoring.
machine # [   18.934440] systemd-udevd[354]: /nix/store/silmhfrd19qkna8dknyn2wn7pckp393a-systemd-255.2/lib/udev/rules.d/50-udev-default.rules:44 Unknown group 'input', ignoring.
machine # [   18.935433] systemd-udevd[354]: /nix/store/silmhfrd19qkna8dknyn2wn7pckp393a-systemd-255.2/lib/udev/rules.d/50-udev-default.rules:47 Unknown group 'video', ignoring.
machine # [   18.936574] systemd-udevd[354]: /nix/store/silmhfrd19qkna8dknyn2wn7pckp393a-systemd-255.2/lib/udev/rules.d/50-udev-default.rules:48 Unknown group 'video', ignoring.
machine # [   18.937860] systemd-udevd[354]: /nix/store/silmhfrd19qkna8dknyn2wn7pckp393a-systemd-255.2/lib/udev/rules.d/50-udev-default.rules:49 Unknown group 'video', ignoring.
machine # [   18.939336] systemd-udevd[354]: /nix/store/silmhfrd19qkna8dknyn2wn7pckp393a-systemd-255.2/lib/udev/rules.d/50-udev-default.rules:50 Unknown group 'video', ignoring.
machine # [   18.940625] systemd-udevd[354]: /nix/store/silmhfrd19qkna8dknyn2wn7pckp393a-systemd-255.2/lib/udev/rules.d/50-udev-default.rules:51 Unknown group 'video', ignoring.
machine # [   18.941836] systemd-udevd[354]: /nix/store/silmhfrd19qkna8dknyn2wn7pckp393a-systemd-255.2/lib/udev/rules.d/50-udev-default.rules:52 Unknown group 'video', ignoring.
machine # [   18.943259] systemd-udevd[354]: /nix/store/silmhfrd19qkna8dknyn2wn7pckp393a-systemd-255.2/lib/udev/rules.d/50-udev-default.rules:54 Unknown group 'render', ignoring.
machine # [   18.944522] systemd-udevd[354]: /nix/store/silmhfrd19qkna8dknyn2wn7pckp393a-systemd-255.2/lib/udev/rules.d/50-udev-default.rules:55 Unknown group 'render', ignoring.
machine # [   18.945733] systemd-udevd[354]: /nix/store/silmhfrd19qkna8dknyn2wn7pckp393a-systemd-255.2/lib/udev/rules.d/50-udev-default.rules:56 Unknown group 'render', ignoring.
machine # [   18.947197] systemd-udevd[354]: /nix/store/silmhfrd19qkna8dknyn2wn7pckp393a-systemd-255.2/lib/udev/rules.d/50-udev-default.rules:58 Unknown group 'sgx', ignoring.
machine # [   18.948452] systemd-udevd[354]: /nix/store/silmhfrd19qkna8dknyn2wn7pckp393a-systemd-255.2/lib/udev/rules.d/50-udev-default.rules:59 Unknown group 'sgx', ignoring.
machine # [   18.949642] systemd-udevd[354]: /nix/store/silmhfrd19qkna8dknyn2wn7pckp393a-systemd-255.2/lib/udev/rules.d/50-udev-default.rules:65 Unknown group 'audio', ignoring.
machine # [   18.951045] systemd-udevd[354]: /nix/store/silmhfrd19qkna8dknyn2wn7pckp393a-systemd-255.2/lib/udev/rules.d/50-udev-default.rules:75 Unknown group 'audio', ignoring.
machine # [   18.952298] systemd-udevd[354]: /nix/store/silmhfrd19qkna8dknyn2wn7pckp393a-systemd-255.2/lib/udev/rules.d/50-udev-default.rules:76 Unknown group 'audio', ignoring.
machine # [   18.953519] systemd-udevd[354]: /nix/store/silmhfrd19qkna8dknyn2wn7pckp393a-systemd-255.2/lib/udev/rules.d/50-udev-default.rules:77 Unknown group 'video', ignoring.
machine # [   18.954826] systemd-udevd[354]: /nix/store/silmhfrd19qkna8dknyn2wn7pckp393a-systemd-255.2/lib/udev/rules.d/50-udev-default.rules:79 Unknown group 'lp', ignoring.
machine # [   18.956193] systemd-udevd[354]: /nix/store/silmhfrd19qkna8dknyn2wn7pckp393a-systemd-255.2/lib/udev/rules.d/50-udev-default.rules:80 Unknown group 'lp', ignoring.
machine # [   18.957556] systemd-udevd[354]: /nix/store/silmhfrd19qkna8dknyn2wn7pckp393a-systemd-255.2/lib/udev/rules.d/50-udev-default.rules:81 Unknown group 'lp', ignoring.
machine # [   18.958794] systemd-udevd[354]: /nix/store/silmhfrd19qkna8dknyn2wn7pckp393a-systemd-255.2/lib/udev/rules.d/50-udev-default.rules:82 Unknown group 'lp', ignoring.
machine # [   18.959956] systemd-udevd[354]: /nix/store/silmhfrd19qkna8dknyn2wn7pckp393a-systemd-255.2/lib/udev/rules.d/50-udev-default.rules:83 Unknown group 'lp', ignoring.
machine # [   18.961359] systemd-udevd[354]: /nix/store/silmhfrd19qkna8dknyn2wn7pckp393a-systemd-255.2/lib/udev/rules.d/50-udev-default.rules:84 Unknown group 'lp', ignoring.
machine # [   18.962588] systemd-udevd[354]: /nix/store/silmhfrd19qkna8dknyn2wn7pckp393a-systemd-255.2/lib/udev/rules.d/50-udev-default.rules:86 Unknown group 'disk', ignoring.
machine # [   18.963743] systemd-udevd[354]: /nix/store/silmhfrd19qkna8dknyn2wn7pckp393a-systemd-255.2/lib/udev/rules.d/50-udev-default.rules:87 Unknown group 'cdrom', ignoring.
machine # [   18.965344] systemd-udevd[354]: /nix/store/silmhfrd19qkna8dknyn2wn7pckp393a-systemd-255.2/lib/udev/rules.d/50-udev-default.rules:88 Unknown group 'cdrom', ignoring.
machine # [   18.966605] systemd-udevd[354]: /nix/store/silmhfrd19qkna8dknyn2wn7pckp393a-systemd-255.2/lib/udev/rules.d/50-udev-default.rules:89 Unknown group 'cdrom', ignoring.
machine # [   18.967791] systemd-udevd[354]: /nix/store/silmhfrd19qkna8dknyn2wn7pckp393a-systemd-255.2/lib/udev/rules.d/50-udev-default.rules:90 Unknown group 'cdrom', ignoring.
machine # [   18.969174] systemd-udevd[354]: /nix/store/silmhfrd19qkna8dknyn2wn7pckp393a-systemd-255.2/lib/udev/rules.d/50-udev-default.rules:91 Unknown group 'cdrom', ignoring.
machine # [   18.970432] systemd-udevd[354]: /nix/store/silmhfrd19qkna8dknyn2wn7pckp393a-systemd-255.2/lib/udev/rules.d/50-udev-default.rules:93 Unknown group 'tape', ignoring.
machine # [   18.971611] systemd-udevd[354]: /nix/store/silmhfrd19qkna8dknyn2wn7pckp393a-systemd-255.2/lib/udev/rules.d/50-udev-default.rules:94 Unknown group 'disk', ignoring.
machine # [   18.973135] systemd-udevd[354]: /nix/store/silmhfrd19qkna8dknyn2wn7pckp393a-systemd-255.2/lib/udev/rules.d/50-udev-default.rules:95 Unknown group 'disk', ignoring.
machine # [   18.974412] systemd-udevd[354]: /nix/store/silmhfrd19qkna8dknyn2wn7pckp393a-systemd-255.2/lib/udev/rules.d/50-udev-default.rules:96 Unknown group 'disk', ignoring.
machine # [   18.977890] systemd-udevd[354]: /nix/store/silmhfrd19qkna8dknyn2wn7pckp393a-systemd-255.2/lib/udev/rules.d/50-udev-default.rules:97 Unknown group 'disk', ignoring.
machine # [   18.978958] systemd-udevd[354]: /nix/store/silmhfrd19qkna8dknyn2wn7pckp393a-systemd-255.2/lib/udev/rules.d/50-udev-default.rules:98 Unknown group 'disk', ignoring.
machine # [   18.979960] systemd-udevd[354]: /nix/store/silmhfrd19qkna8dknyn2wn7pckp393a-systemd-255.2/lib/udev/rules.d/50-udev-default.rules:99 Unknown group 'disk', ignoring.
machine # [   18.981142] systemd-udevd[354]: /nix/store/silmhfrd19qkna8dknyn2wn7pckp393a-systemd-255.2/lib/udev/rules.d/50-udev-default.rules:100 Unknown group 'disk', ignoring.
machine # [   18.982390] systemd-udevd[354]: /nix/store/silmhfrd19qkna8dknyn2wn7pckp393a-systemd-255.2/lib/udev/rules.d/50-udev-default.rules:109 Unknown group 'kvm', ignoring.
machine # [   18.983776] systemd-udevd[354]: /nix/store/silmhfrd19qkna8dknyn2wn7pckp393a-systemd-255.2/lib/udev/rules.d/50-udev-default.rules:114 Unknown group 'kvm', ignoring.
machine # [   18.985027] systemd-udevd[354]: /nix/store/silmhfrd19qkna8dknyn2wn7pckp393a-systemd-255.2/lib/udev/rules.d/50-udev-default.rules:116 Unknown group 'kvm', ignoring.
machine # [   18.986232] systemd-udevd[354]: /nix/store/silmhfrd19qkna8dknyn2wn7pckp393a-systemd-255.2/lib/udev/rules.d/50-udev-default.rules:118 Unknown group 'kvm', ignoring.
machine # [   18.999015] systemd-udevd[354]: Failed to send readiness notification, ignoring: Connection refused
machine # Failed to restart sysinit-reactivation.target: Failed to activate service 'org.freedesktop.systemd1': timed out (service_start_timeout=25000ms)
machine # See system logs and 'systemctl status sysinit-reactivation.target' for details.
machine # [   39.914489] dbus-daemon[517]: [system] Failed to activate service 'org.freedesktop.systemd1': timed out (service_start_timeout=25000ms)
machine # [   42.360497] dbus-daemon[540]: [system] Failed to activate service 'org.freedesktop.systemd1': timed out (service_start_timeout=25000ms)
machine # Failed to restart sysinit-reactivation.target: Failed to activate service 'org.freedesktop.systemd1': timed out (service_start_timeout=25000ms)
machine # See system logs and 'systemctl status sysinit-reactivation.target' for details.
machine # [   64.958779] dbus-daemon[517]: [system] Failed to activate service 'org.freedesktop.systemd1': timed out (service_start_timeout=25000ms)
machine # '/nix/store/ykh63k41nn0x7x04h0f4wp7f3qm2cg79-system-path/bin/busctl --json=short call org.freedesktop.systemd1 /org/freedesktop/systemd1 org.freedesktop.systemd1.Manager ListUnitsByNames as 1 -- dbus.service' exited with value 1 at /run/current-system/specialisation/new-generation/bin/switch-to-configuration line 145.
machine: output: remounting /etc...
Attaching mount /tmp/tmp.jk4ovg5p0T -> /etc
Moving single attached mount
Activation script snippet 'etc' failed (1)
Test "switching to a new generation" failed with error: "command `/run/current-system/specialisation/new-generation/bin/switch-to-configuration switch` failed (exit code 1)"
cleanup
kill machine (pid 9)
machine # qemu-system-aarch64: terminating on signal 15 from pid 6 (/nix/store/c2ihwljm9539flclgf2v8nqr476nylq3-python3-3.11.8/bin/python3.11)
(finished: cleanup, in 0.04 seconds)
kill vlan (pid 7)
machine # [   67.418289] dbus-daemon[540]: [system] Failed to activate service 'org.freedesktop.systemd1': timed out (service_start_timeout=25000ms)
machine # '/nix/store/slpx9wrhcs2dbfi7h6y1dg2s1zq0xqql-system-path/bin/busctl --json=short call org.freedesktop.systemd1 /org/freedesktop/systemd1 org.freedesktop.systemd1.Manager ListUnitsByNames as 1 -- dbus.service' exited with value 1 at /run/current-system/specialisation/new-generation/bin/switch-to-configuration line 145.
machine: output: remounting /etc...
Attaching mount /tmp/tmp.cq7DPtcYKH -> /etc
Moving single attached mount
Activation script snippet 'etc' failed (1)
Activation script snippet 'hashes' failed (1)
Test "switching to a new generation" failed with error: "command `/run/current-system/specialisation/new-generation/bin/switch-to-configuration switch` failed (exit code 1)"
cleanup
kill machine (pid 9)
machine # qemu-system-aarch64: terminating on signal 15 from pid 6 (/nix/store/c2ihwljm9539flclgf2v8nqr476nylq3-python3-3.11.8/bin/python3.11)
(finished: cleanup, in 0.04 seconds)
kill vlan (pid 7)
```

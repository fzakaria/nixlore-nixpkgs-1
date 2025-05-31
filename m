From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] buildOctavePackage: add passthru tests
Date: Sat, 31 May 2025 22:33:47 +0000
Message-ID: <411718.c2925886771@nixpkgs.nixlore.dev>
In-Reply-To: <411718@nixpkgs.nixlore.dev>
References: <411718@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411718#issuecomment-2925886771
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I could use some help, since i don't know any matlab nor octave.

* `octavePackages.audio.tests.testOctavePkgTests` -> `/nix/store/x461wg9crrk3njsfx5al0bswv5sz3paj-octave-10.1.0-audio-2.0.5-pkg-test`
* `octavePackages.bim.tests.testOctavePkgTests` -> `/nix/store/4i5balxh4zy3gv7vg3812s773igzj990-octave-10.1.0-bim-1.1.6-pkg-test`
* `octavePackages.bsltl.tests.testOctavePkgTests` -> `/nix/store/3ijlicw576cy53sk886cdwfi6n6la31h-octave-10.1.0-bsltl-1.3.1-pkg-test`
* `octavePackages.cgi.tests.testOctavePkgTests` -> `/nix/store/ssmnxbhqpr0gybb090k6m6szjxk2zgk3-octave-10.1.0-cgi-0.1.2-pkg-test`
* `octavePackages.communications.tests.testOctavePkgTests` -> `/nix/store/fay5r0kylj9mbc5n2dzk4zg7bl0zr6r2-octave-10.1.0-communications-1.2.7-pkg-test`
* `octavePackages.control.tests.testOctavePkgTests` -> `/nix/store/2l1bhm9brs519q40svp8k917vspm7rcf-octave-10.1.0-control-3.6.1-pkg-test`
* `octavePackages.database.tests.testOctavePkgTests` -> `/nix/store/ch3f4vxfb1vf7553s4rmdl3hzrv3xa0a-octave-10.1.0-database-2.4.4-pkg-test`
* `octavePackages.dataframe.tests.testOctavePkgTests` -> `/nix/store/bfdzqigwn1vp1w5wxrgsqp5qpdid9sxi-octave-10.1.0-dataframe-1.2.0-pkg-test`
* `octavePackages.dicom.tests.testOctavePkgTests` -> `/nix/store/22hj1bddivswz89gg3jws6alg6ka5wsl-octave-10.1.0-dicom-0.6.1-pkg-test`
* `octavePackages.divand.tests.testOctavePkgTests` -> `/nix/store/f1ms1n0jd0qnhw5ks35vl5m9ri20sm86-octave-10.1.0-divand-1.1.2-pkg-test`
* `octavePackages.doctest.tests.testOctavePkgTests` -> `/nix/store/072h66q91m5n5c6qd423jf8zchwpr9b7-octave-10.1.0-doctest-0.8.0-pkg-test`
* `octavePackages.fpl.tests.testOctavePkgTests` -> `/nix/store/1aijwg5vzdirbk0b348xzwip9za7mqxv-octave-10.1.0-fpl-1.3.5-pkg-test`
* `octavePackages.fuzzy-logic-toolkit.tests.testOctavePkgTests` -> `/nix/store/ffb4yzysdvvzyyri6fk3z5wycbryc28l-octave-10.1.0-fuzzy-logic-toolkit-0.6.1-pkg-test`
* `octavePackages.ga.tests.testOctavePkgTests` -> `/nix/store/zkvhlimp0bkwm776b8kb3s9pnglnma38-octave-10.1.0-ga-0.10.4-pkg-test`
* `octavePackages.general.tests.testOctavePkgTests` -> `/nix/store/vjw5dm3bah5pwdapbqq56yij3wgqzcbs-octave-10.1.0-general-2.1.3-pkg-test`
* `octavePackages.generate_html.tests.testOctavePkgTests` -> `/nix/store/27byq3j0i6ay9866rj99dphlqrqxsy78-octave-10.1.0-generate_html-0.3.3-pkg-test`
* `octavePackages.geometry.tests.testOctavePkgTests` -> `/nix/store/qm1rmk9gi6xd2ki6sirxrq9c49s4krzj-octave-10.1.0-geometry-unstable-2021-07-07-pkg-test`
* `octavePackages.image-acquisition.tests.testOctavePkgTests` -> `/nix/store/qb5gi411r14f0qba0m4zrgiaa98rbmj5-octave-10.1.0-image-acquisition-0.3.0-pkg-test`
* `octavePackages.image.tests.testOctavePkgTests` -> `/nix/store/8xk6cv5rrp9my2zakv3lkzyq5d2l65pn-octave-10.1.0-image-2.16.1-pkg-test`
* `octavePackages.instrument-control.tests.testOctavePkgTests` -> `/nix/store/n2bmlgq07i0bix1isnd9cfbr2jg3bz5h-octave-10.1.0-instrument-control-0.9.5-pkg-test`
* `octavePackages.interval.tests.testOctavePkgTests` -> `/nix/store/6gqvqfhldf6n7pzadbh0g4sxfrxhv295-octave-10.1.0-interval-3.2.1-pkg-test`
* `octavePackages.io.tests.testOctavePkgTests` -> `/nix/store/k52dw1g7h2n2hc7dzppv418av2xcw6ww-octave-10.1.0-io-2.7.0-pkg-test`
* `octavePackages.linear-algebra.tests.testOctavePkgTests` -> `/nix/store/kai1h3pg5gj09ig58zrkjx43iia6b4sy-octave-10.1.0-linear-algebra-2.2.3-pkg-test`
* `octavePackages.lssa.tests.testOctavePkgTests` -> `/nix/store/n3yjgw9i164kgg9gb404849asycr2hip-octave-10.1.0-lssa-0.1.4-pkg-test`
* `octavePackages.matgeom.tests.testOctavePkgTests` -> `/nix/store/qbzsdwx7grwwddn51vnd77x2qfifkiz2-octave-10.1.0-matgeom-1.2.4-pkg-test`
* `octavePackages.miscellaneous.tests.testOctavePkgTests` -> `/nix/store/qn2v46zkvx00b9qpaxsikn1ad8qiq0qi-octave-10.1.0-miscellaneous-1.3.1-pkg-test`
* `octavePackages.msh.tests.testOctavePkgTests` -> `/nix/store/zhfjlfmmxwwgpq43dad0f4lnn1vzpwqk-octave-10.1.0-msh-1.0.12-pkg-test`
* `octavePackages.mvn.tests.testOctavePkgTests` -> `/nix/store/hz9cb4fkm54d9ynqagph75kwjrz85ghg-octave-10.1.0-mvn-1.1.0-pkg-test`
* `octavePackages.nan.tests.testOctavePkgTests` -> `/nix/store/hfznv5cpjs1mhs29mnmw6vcff73542s5-octave-10.1.0-nan-3.7.0-pkg-test`
* `octavePackages.ncarray.tests.testOctavePkgTests` -> `/nix/store/lch0msk36miayprzkpqi379q3qrxga0k-octave-10.1.0-ncarray-1.0.6-pkg-test`
* `octavePackages.netcdf.tests.testOctavePkgTests` -> `/nix/store/h0dzmzr2nibsgl4lyxdb1ji809d1mv9x-octave-10.1.0-netcdf-1.0.18-pkg-test`
* `octavePackages.nurbs.tests.testOctavePkgTests` -> `/nix/store/crx2lhkb936ycyqji3dvm19m73za6ld4-octave-10.1.0-nurbs-1.4.4-pkg-test`
* `octavePackages.octclip.tests.testOctavePkgTests` -> `/nix/store/2lxrmz5ps73ilgblchhblwpkf2y20sfq-octave-10.1.0-octclip-2.0.3-pkg-test`
* `octavePackages.octproj.tests.testOctavePkgTests` -> `/nix/store/bhihjyadc5qjcwfq4c9zr18afa6sb8vj-octave-10.1.0-octproj-3.0.2-pkg-test`
* `octavePackages.optics.tests.testOctavePkgTests` -> `/nix/store/rpvywxbj6y6alxb6b82dksxfiwrn095p-octave-10.1.0-optics-0.1.4-pkg-test`
* `octavePackages.optiminterp.tests.testOctavePkgTests` -> `/nix/store/y7pfb6yabih8sz1clad2ji8h8zgam2hi-octave-10.1.0-optiminterp-0.3.7-pkg-test`
* `octavePackages.quaternion.tests.testOctavePkgTests` -> `/nix/store/crlidgqqib71j6q7sc3biz48gcrgcfr3-octave-10.1.0-quaternion-2.4.0-pkg-test`
* `octavePackages.signal.tests.testOctavePkgTests` -> `/nix/store/4vwyz7wjgcnpcsav93k1a9cv0hb2ynqk-octave-10.1.0-signal-1.4.6-pkg-test`
* `octavePackages.sockets.tests.testOctavePkgTests` -> `/nix/store/di8j18q1brhc0qwdkncqlx3zaw03115x-octave-10.1.0-sockets-1.4.1-pkg-test`
* `octavePackages.splines.tests.testOctavePkgTests` -> `/nix/store/8xwi4z0a483ksj8rq4q1dmdfbamzjbdf-octave-10.1.0-splines-1.3.5-pkg-test`
* `octavePackages.statistics.tests.testOctavePkgTests` -> `/nix/store/i8hyn03bk3pnmgcn8kib5q8nlj0bklc1-octave-10.1.0-statistics-1.7.0-pkg-test`
* `octavePackages.stk.tests.testOctavePkgTests` -> `/nix/store/24azbi7cfbv4dvddpxr7y72d35542vzs-octave-10.1.0-stk-2.8.1-pkg-test`
* `octavePackages.strings.tests.testOctavePkgTests` -> `/nix/store/ircxy6z04im43fn5dbyxyafzpq1wrisq-octave-10.1.0-strings-1.3.1-pkg-test`
* `octavePackages.struct.tests.testOctavePkgTests` -> `/nix/store/pnsykqvfabz3h6d6kkx628fsdl7z4f2v-octave-10.1.0-struct-1.0.18-pkg-test`
* `octavePackages.symbolic.tests.testOctavePkgTests` -> `/nix/store/sgffdn5f9xh2kpb81daf20jgslc9c8lh-octave-10.1.0-symbolic-3.2.1-pkg-test`
* `octavePackages.tsa.tests.testOctavePkgTests` -> `/nix/store/zza9bjr3lswi6frq5vj9ahwxr03fgswq-octave-10.1.0-tsa-4.6.3-pkg-test`
* `octavePackages.video.tests.testOctavePkgTests` -> `/nix/store/ica9nn6xvj4j2xr1jv2j111qy5v8267d-octave-10.1.0-video-2.1.3-pkg-test`
* `octavePackages.windows.tests.testOctavePkgTests` -> `/nix/store/247c9ljyyqx47l4klh1sl2pxl61c4yax-octave-10.1.0-windows-1.6.5-pkg-test`
* `octavePackages.zeromq.tests.testOctavePkgTests` -> `/nix/store/5vnc5jznida4cnq9d527v36y5n0gddi0-octave-10.1.0-zeromq-1.5.5-pkg-test`


All tests "pass", but the problem is that the exit code does not reflect wether the test passed or not.

```
Failure Summary:
  ..0-env/share/octave/octave_packages/audio-2.0.5/midicallback.m  pass    1/2
                                                                   FAIL    1
  ..0-env/share/octave/octave_packages/audio-2.0.5/midicontrols.m  pass    0/1
                                                                   FAIL    1
  ..1.0-env/share/octave/octave_packages/audio-2.0.5/mididevice.m  pass    0/1
                                                                   FAIL    1
  ...0-env/share/octave/octave_packages/audio-2.0.5/mididevinfo.m  pass    0/1
                                                                   FAIL    1
  ...1.0-env/share/octave/octave_packages/audio-2.0.5/midiflush.m  pass    1/2
                                                                   FAIL    1
Summary:

  PASS                               62
  FAIL                                5
```

Is there any flag i can add or need i grep for something like `" FAIL *0$"`?

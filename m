From: "aucub" <78630225+aucub@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] keyguard: 1.7.0 -> 1.7.1
Date: Sat, 21 Dec 2024 12:10:04 +0000
Message-ID: <367081.patch.e5f0c210c2c6@nixpkgs.nixlore.dev>
In-Reply-To: <367081@nixpkgs.nixlore.dev>
References: <367081@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367081/commits/e5f0c210c2c6dfa6b7c5dc762b3f1a98e8db6241
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ke/keyguard/deps.json   | 339 ++++++++++++++-------------
 pkgs/by-name/ke/keyguard/package.nix |  12 +-
 2 files changed, 178 insertions(+), 173 deletions(-)

diff --git a/pkgs/by-name/ke/keyguard/deps.json b/pkgs/by-name/ke/keyguard/deps.json
index a6a7de755ad6..e55dfddc85aa 100644
--- a/pkgs/by-name/ke/keyguard/deps.json
+++ b/pkgs/by-name/ke/keyguard/deps.json
@@ -90,29 +90,29 @@
    "module": "sha256-sTorfGTA8vNJoZ31EjYO2RemP4lPw94peh/eT7KHVGw=",
    "pom": "sha256-jJ19VEqBvl8eje0qT/R0wn6V1S1Qj1nUeSker3/gM38="
   },
-  "androidx/camera#camera-camera2/1.4.0": {
-   "module": "sha256-drgu7NQwOhjrk/GIkO+iBqZ4bbRA9QTEgjhRy83DJ64=",
-   "pom": "sha256-K+q0XeFlcncn4+U0xXOI5WHUPA6WYWqb+EzbNLOhhYM="
+  "androidx/camera#camera-camera2/1.4.1": {
+   "module": "sha256-hBH6vq8kV2ZmPSnYn6qE+VPeb0WmTP2nqYbD7YCQnIw=",
+   "pom": "sha256-J2Ak0/HekxS/8cpgCAjMwpfr9jOr654FwdEAsHHX0aU="
   },
-  "androidx/camera#camera-core/1.4.0": {
-   "module": "sha256-YhzS8TFlQWPLeWci6brGUre2718uWInyveyK3lrev+c=",
-   "pom": "sha256-kIxHGTVflkb/V2A1BFxYfUT/2KEozDnMkxn3jvex6Rk="
+  "androidx/camera#camera-core/1.4.1": {
+   "module": "sha256-AyxBnCJIqnHzCFUfVuhDtijRD1wDCLW7l2NxCCIsAYc=",
+   "pom": "sha256-a5vkytmz0m7YXDaLGGcysNGEZjm1kjfFXsIluJoYKSU="
   },
-  "androidx/camera#camera-extensions/1.4.0": {
-   "module": "sha256-ynxFG03NNyf2nnQUFDULo9T8q4ZTLdVuXZe4EbH5FrE=",
-   "pom": "sha256-qYJFwM6WPQVNBP0G3wNxjmyeRo0vOJDqNqW5CZAUbSo="
+  "androidx/camera#camera-extensions/1.4.1": {
+   "module": "sha256-wj86YGPdcU55ynTNNArM/GIbXs4TVmqTCt25YKx11sI=",
+   "pom": "sha256-3J3JgrYj05vZGEWKAbs8sOXZPvKzwIUNamKvnmA6+TA="
   },
-  "androidx/camera#camera-lifecycle/1.4.0": {
-   "module": "sha256-ZdPS2POtzpQ4VYFP6fqKXZTb9vQmQJVge9O6ntIAGpw=",
-   "pom": "sha256-xxDllk/kVcjZ9tNHsMLdhL1Jngi+URow4z5HU0AmKZg="
+  "androidx/camera#camera-lifecycle/1.4.1": {
+   "module": "sha256-rGZn0EF56I8AvvlG8dSvdwCD1ewbnlSiHFHmS2Qru9w=",
+   "pom": "sha256-gM8LuX3p+Sy6gBLEWQaO6FzlDwC2IKmpHkM/DWoU3fw="
   },
-  "androidx/camera#camera-video/1.4.0": {
-   "module": "sha256-mRe3EQjOtA+wIaLhCq6JgiryhDqxyENHUGtORuBtGMw=",
-   "pom": "sha256-q6ysRQwBXzE3zctyAwsYUiq4svySo7b1UKAVQ/z2slU="
+  "androidx/camera#camera-video/1.4.1": {
+   "module": "sha256-xd7L80So2sy4RpfGngR290++da2OxIMzJMmpexfqFRE=",
+   "pom": "sha256-WVLLr0I9nnjwJoLRER/m5w+Yd+f16+yJxaDAvxTJEjw="
   },
-  "androidx/camera#camera-view/1.4.0": {
-   "module": "sha256-SGpo2BPphB1W23EWWgvjo3GLQ9xw5ecWDhIUmaPJ1S8=",
-   "pom": "sha256-9y8oiFiMIJat0Od1nc1ae6VSfl7bkqd3h86MFXhOr40="
+  "androidx/camera#camera-view/1.4.1": {
+   "module": "sha256-8LeDHBJwiUIuZJ4NgLA5ZUibkT31TJS5Zopsy2RZQcs=",
+   "pom": "sha256-SbWv35wXUTHOLIdrBpJkdPBFbEw0hTvgaeHPtHJe6Tw="
   },
   "androidx/collection#collection-jvm/1.5.0-alpha03": {
    "jar": "sha256-o/liws1guFkyk2RkNKEZU9o2CeZftScnFsCi9KvVT7k=",
@@ -2112,68 +2112,68 @@
    "module": "sha256-iudmnpXhbVcoZ74lGx6jkWg3X//6ksd/ETjRSk80GgY=",
    "pom": "sha256-SzlUFp02r11bGgxSfgytL026K1PGyFdvRsZkTG6GZoo="
   },
-  "io/ktor#ktor-client-content-negotiation-jvm/3.0.2": {
-   "jar": "sha256-smkDhpPtX9Gnb3vHFb0PbqYNmLCambckNSmFt2FtpsU=",
-   "module": "sha256-48nuFT6n5OuvCOE3VJs1kC54AO/Y/N4VUzV1GzQDwM8=",
-   "pom": "sha256-3iUm4xbM8wNxk5k6ZaQL3wrEFThCtFf+HpNA4AIZs3I="
+  "io/ktor#ktor-client-content-negotiation-jvm/3.0.3": {
+   "jar": "sha256-aDgpNjNFq7WeIPat+zMj1quxALpNRsEAAvoMG60UlTI=",
+   "module": "sha256-rDy3We668Sbg7GQ0roWdraA75HRrMZyA9c+SuO99Q+g=",
+   "pom": "sha256-zklXo7R70h+ZMV8gObY+EvH6prLg0OqxaBT0QndLjX0="
   },
-  "io/ktor#ktor-client-content-negotiation/3.0.2": {
-   "jar": "sha256-orv5q+AKx9jNqXDO3N+HDjh+chG/tqA/GyqjH4OdVU4=",
-   "module": "sha256-zUQpT1Tcd+eJfmC94rzbGaitY+oYrlCd6INdlvHPXEA=",
-   "pom": "sha256-1BKOfOcKhtt4CDfhZv/EQkGU7lEVUGWcYTEqqinL1TY="
+  "io/ktor#ktor-client-content-negotiation/3.0.3": {
+   "jar": "sha256-tf0o5iw51qB4Y/amkLk1yQc/BPBXOCMacir50TBQnQY=",
+   "module": "sha256-O06FUfzviypHULgra58ADv9XY/akktPteVqFjSn7Zxg=",
+   "pom": "sha256-L3mineB78DJCmODDH5HCfdFHKbpuPJI4vxbw+dGnyNU="
   },
-  "io/ktor#ktor-client-core-jvm/3.0.2": {
-   "jar": "sha256-i7cBBilXEUg1k5m+jkMAx/jql1Pe/+LwAkAIJvp6Nvw=",
-   "module": "sha256-5/o3uLUrC+l+q9Aj3MGZOv4CL2CuQT6NtwFDsmIydoI=",
-   "pom": "sha256-9TDD5GZ80hlZvUTt5bQ9HEqsZfR4gD9ipXi1yyJUEJc="
+  "io/ktor#ktor-client-core-jvm/3.0.3": {
+   "jar": "sha256-49F00WVIAjgFBBsppC+xNb/jGCU007+fg51YITN/jWk=",
+   "module": "sha256-3sxfruNVHBOTGs+UZAEoQG3aCOdeS9kQpVJPy7zmRcY=",
+   "pom": "sha256-VgcmMBkZXnsr3L5IXN+6Q0TQ2re+BuiDU0Q6kMtVuQE="
   },
-  "io/ktor#ktor-client-core/3.0.2": {
-   "jar": "sha256-0JmK7CJJUvScFkqyIVcIEKb7xbdzfQtjOu8uIhwnWk4=",
-   "module": "sha256-yyQTgUEWVUYeh2sfnStKmVMCi/xgq/XmThBriBYyge8=",
-   "pom": "sha256-WD73LhyjurOqAO2QJcO1UKdaXVfQscv+5TJwGt5zV3I="
+  "io/ktor#ktor-client-core/3.0.3": {
+   "jar": "sha256-1eWGy1qSYIx8Eu5h9Q2QNYtZtSTWuiXOE9LuJqX87/g=",
+   "module": "sha256-xct1TTMOkdHNf3fMCCBeeT57xmmpyuGHqiEPs+dc2as=",
+   "pom": "sha256-6f576kgFKdQhOWzkAMDGhPHLZDpd2O9w40xrOSPU0WA="
   },
   "io/ktor#ktor-client-darwin/3.0.0": {
    "module": "sha256-GXxqh0vyPTsH5HPIUnpG34WtfbRwQ6XC4uBga1rsJ3c=",
    "pom": "sha256-5vYXKJXZezPLdShe5XWT7Jf3CMEptt0XSlEl0MAg6bM="
   },
-  "io/ktor#ktor-client-logging-jvm/3.0.2": {
-   "jar": "sha256-JWRC1PP0WFvHaEvhfgsFPCHB+pTDyJJ4O1JxBiC1y00=",
-   "module": "sha256-6QUqA0fHtGm8tYZ4WE7LX1lTT0unA4s4pqIPU6Ku+fs=",
-   "pom": "sha256-RGpNknVdYKhJPP252V1v7QD6i+YPwbhObDHLwNM6Lw8="
-  },
-  "io/ktor#ktor-client-logging/3.0.2": {
-   "jar": "sha256-U3uR+/VZkspOzuNIUuhKqPZKabJcaHRy0ozFuK9tHGw=",
-   "module": "sha256-we7NVe7tdbHRX0n/2Rp/QHMJsYDdNEA+9+rxSiVsoQs=",
-   "pom": "sha256-8/4gNQizADvHfhDQ0NIuERGDmhfUryTOqUgV22zR0NQ="
-  },
-  "io/ktor#ktor-client-okhttp-jvm/3.0.2": {
-   "jar": "sha256-EZmfSJOQd5OwiDq/hP77h7Vvy0kamkgPb30Pn9W0+Zs=",
-   "module": "sha256-VFU+noAlttKZtGo9Br3QaPvtILVSwVlbPppIqYyfHVY=",
-   "pom": "sha256-jdFCtaTwR1EUo5xUdZ+ZsMO1nYp+Wr2PzxvfBtxSNxA="
-  },
-  "io/ktor#ktor-client-okhttp/3.0.2": {
-   "module": "sha256-YsVebzglgaU1mXpMJzGj1/DggzjRcbQTM+/rrj5NvSA=",
-   "pom": "sha256-z8eViUeIUNrvq61hcEDL0+SZXyiVvrjQxa8THBCbe5Y="
-  },
-  "io/ktor#ktor-client-websockets-jvm/3.0.2": {
-   "jar": "sha256-XIRse1gnYna39jmm/yUD2RF7IdzucZ98TcwvgKMxzMk=",
-   "module": "sha256-Lbibhw80WE2Kj0594w8maa/MdFg/4WqBKpIbMN0jFkA=",
-   "pom": "sha256-NXFFWJNUfA+7JZFkawY54XCGOxNOTgKrLgtQmTetm5s="
-  },
-  "io/ktor#ktor-client-websockets/3.0.2": {
-   "jar": "sha256-UoAWp5HWfHmLmcMPhz8q4nX9H1bmLtI17z2jfmTtvcI=",
-   "module": "sha256-ok+4VYHiK8e9Lu8JBSaY3a243Wmo35atE3TqtTnGsyc=",
-   "pom": "sha256-bem6eLKqK/V+nGrf5mg0IQ4am5v3Eru5y3LaUuiS+UQ="
-  },
-  "io/ktor#ktor-events-jvm/3.0.2": {
-   "jar": "sha256-EIqZtNrT15yhE+ojQ6B2nfx30Ue4Xr7NPRa3S07T+5s=",
-   "module": "sha256-1R+ro3hzYdHH95WQpuBgPFZoZxOX1YC0MNlZ6ImDFkM=",
-   "pom": "sha256-B973LVJCKSAxbMhRGDZAoAOI3Jin7Z7wqhA5jfrZ0tM="
-  },
-  "io/ktor#ktor-events/3.0.2": {
-   "jar": "sha256-ZBz1NB8sOSVrrG1K/MEZiGJyVSWpPsWrBD3b6zNObhw=",
-   "module": "sha256-gDMC92/Yd3fsCqDzrdDEzEJDdUxmWBkbOfJkCLE/Y2Y=",
-   "pom": "sha256-LdQZtlxRWM7zwU3nbZK9xPCD8LVvqUIq4GKK6WOuCFA="
+  "io/ktor#ktor-client-logging-jvm/3.0.3": {
+   "jar": "sha256-R2H16prp1IOdNgmKh0dhmqpIY1wcpmFqrcYvGGWzXZc=",
+   "module": "sha256-g7e0XlhSSinSqUpJ7NFRTygTGKUP3ORKPNGD6cXIIYM=",
+   "pom": "sha256-KtX0HMIZOeZRkbih4ToA4CqWBIfPgz9XM8Sc7m95rEY="
+  },
+  "io/ktor#ktor-client-logging/3.0.3": {
+   "jar": "sha256-Qjby6gdng1xm1Wsr1w/gQYRr7U3LYv7xokT5O5Fr3tI=",
+   "module": "sha256-n5sz7/EyVnKVMCgT0YFbIn8sexc13FiKKL6W5AiccbM=",
+   "pom": "sha256-Mp8+BZnDBfeXSghqg5EzH0X228ybCmrB6Pph02Sz82I="
+  },
+  "io/ktor#ktor-client-okhttp-jvm/3.0.3": {
+   "jar": "sha256-xJeTGhzEGS5Z0+KMObq0qCGgLaCFa3GiAUqBS7ZFh7s=",
+   "module": "sha256-DpTIa+mzA6BtPOfXSVpJaWMKLozomdrxgPsYj5Hs1rU=",
+   "pom": "sha256-xek3sLqW02ihQvJkQF3TnJSzM/PWUv9J4aZLXbmcUoY="
+  },
+  "io/ktor#ktor-client-okhttp/3.0.3": {
+   "module": "sha256-9fHFhEI9HnODrdpaynk63vSVMEBUty3UZAHzsi3DrVY=",
+   "pom": "sha256-Rc6DKu+ErLWCjooyjQgE5SKK2t0VR8znui2YZA0m9FM="
+  },
+  "io/ktor#ktor-client-websockets-jvm/3.0.3": {
+   "jar": "sha256-NMXDA+w92+udxFJYITbFWBlZf8S4D4lVnWUQyQsoaE0=",
+   "module": "sha256-DAjZJFD62+kIzB6z/SSdBt2KTN/Hz9M8uQq3HBsXAqg=",
+   "pom": "sha256-NhOfIiFS62v2jMumGl3xtrbbP+qOPjFGf5FWT3X8Zyk="
+  },
+  "io/ktor#ktor-client-websockets/3.0.3": {
+   "jar": "sha256-IgWqCSKnh/+7yQFLN31HxMzQNELKWOATB1tclloQNBQ=",
+   "module": "sha256-cWZ3z+Zt5OnlZnbhHi0RrVwzCZjeOSwTSZhN4q0Le48=",
+   "pom": "sha256-ce/3eXnBMNnpsu9yjK9DqucmpWfriNDmZtyluI1gTM4="
+  },
+  "io/ktor#ktor-events-jvm/3.0.3": {
+   "jar": "sha256-MX7nretD4Zdxelq2H6PYdhUUgFygvP9J3gKcTW8rPfI=",
+   "module": "sha256-RVzDSuuuDdSNjWBrDTj2WZFWpnkJTgGMG67D9B8Kzqw=",
+   "pom": "sha256-Y2KIIkC853sxXrLl2SXFvw4zN1ewUW1ninG5mtkZnpo="
+  },
+  "io/ktor#ktor-events/3.0.3": {
+   "jar": "sha256-CQvgXMGJhYpxpf+T7CnpRXabfnlh7aWFd8Ez5izR5Y0=",
+   "module": "sha256-VNDDpnBZJuZf8ff4JLy/ef1V3v4wiHIIIkvuEsDCEgI=",
+   "pom": "sha256-Si3R81AzjnXj0aubHjrXSqcwOiXFuQIVyi4VPIzXvP4="
   },
   "io/ktor#ktor-http-cio-jvm/3.0.0": {
    "jar": "sha256-uMqpcgttvrmKEuPXZlLZePe9237p0QO4xHJ+SK2t+Ew=",
@@ -2184,25 +2184,25 @@
    "module": "sha256-BryhzL2ZnhkXL9sMP9fFchEO2Zb2er/p77yKCqOjX4k=",
    "pom": "sha256-rQVo9KYQTK3KH7vr8bytRxo5cPCCMfE5Lv3WhMZeMKI="
   },
-  "io/ktor#ktor-http-jvm/3.0.2": {
-   "jar": "sha256-3QrzkRwD5KfMU0EHgAHXEZ+RVAp1p59tcEnR1kPkq0I=",
-   "module": "sha256-R7PjucE1MPjp7moIdOteXBnor93OWC5hYU/VJOyF98A=",
-   "pom": "sha256-xN9yB+oy42D9AN1pZWk9pvb0aR8rnkjt1tq1/519I0Y="
+  "io/ktor#ktor-http-jvm/3.0.3": {
+   "jar": "sha256-Dk44tfcJjyafOZYs1480eQJ2N/OXAXZ5ikG+gr1G0so=",
+   "module": "sha256-iy4aRxXd638a38oLsnpm5LV/C6X9vbxv9j5A15go+VQ=",
+   "pom": "sha256-09Fdt7hPKCZG/KCs9jyaw7GBG8FnICgA8uTGuDTh8a0="
   },
-  "io/ktor#ktor-http/3.0.2": {
-   "jar": "sha256-kOxkNWFpkcIfFRLWjIS0rPdEKSiXDKj6hh6mdhlg2Fc=",
-   "module": "sha256-UZWy50GlTTqpoYQxqm6r5+1YtxbL9j1kqgV+hFsHw/s=",
-   "pom": "sha256-CiPqrXbQwqXyxM6+d1kvdRDMBHYcCGMDV9jX41IGhYQ="
+  "io/ktor#ktor-http/3.0.3": {
+   "jar": "sha256-S1Z8m9Q2IBrzuj5YolrDfmWunrzcEbjM0PXHRPJynUs=",
+   "module": "sha256-YVYfRIs/lrxSze7ctVXlZoXH6PM/vq25UXlMViX2p6U=",
+   "pom": "sha256-xNW5v7pXAsJ61x4/noI9Em6ltL/8m6/7ldFuzXELwuw="
   },
-  "io/ktor#ktor-io-jvm/3.0.2": {
-   "jar": "sha256-WfzYa6aIYnSRh29Ck7EU9ZjzItZnlHXUlVOe4fPou6M=",
-   "module": "sha256-CXu8INbFxBhvvzj875Fc0hTK24I5JAYRiwSKLv/WysE=",
-   "pom": "sha256-uGOgwvPB7maetQcEqeUPD8xGZzLows8xJl3kwsbXPXQ="
+  "io/ktor#ktor-io-jvm/3.0.3": {
+   "jar": "sha256-WH9qpKItr0hOu4TuVRPxuJjg/u6scUvS/g3SIy9XreU=",
+   "module": "sha256-q13x+WpG8rNi1N/sYLfWSXJn1eAPIRDEfymJWQQuGTE=",
+   "pom": "sha256-LdELpc2HJyPtDLRNtSlYzAEOUoATTPv7CezOLfYm+lw="
   },
-  "io/ktor#ktor-io/3.0.2": {
-   "jar": "sha256-Q6cjyr20RmeioZg5qaETdkkeWb/mZBplElTzovU9Wmc=",
-   "module": "sha256-FVZihwPt788DvjKpyWTszxQeCUFRASdPQ9qa7C+N8nA=",
-   "pom": "sha256-MCE6X+ubqmc/kG6ykivsg1j1i+Vnb89lWOmNqbvLwyA="
+  "io/ktor#ktor-io/3.0.3": {
+   "jar": "sha256-MMrdHTfIdwcEq8dQ5upou6Q+Q+4F8GhyuszXqnSgTGA=",
+   "module": "sha256-w1bCUQ6Bkv7sGDlnoxWziAYt8ILiJ7Zr2aow0GKOuBs=",
+   "pom": "sha256-LiSeGI8KVudkhIJPpyDeKM44yevN6UXB6k0MNdu1RGo="
   },
   "io/ktor#ktor-network-jvm/3.0.0": {
    "jar": "sha256-aKbOFcq9o5XK+Nq1X6+NfcnjH3BshrLOkMz+dHSIwwU=",
@@ -2222,65 +2222,65 @@
    "module": "sha256-3EgpWzP2klWeajqD3fBLMXBIVt7y86oaF4x7qyKM4qQ=",
    "pom": "sha256-A8TtZp2CmBY+KwEWDTKyqtNMpMtY40U8UYP6xzjY2NE="
   },
-  "io/ktor#ktor-serialization-jvm/3.0.2": {
-   "jar": "sha256-CDdsfpgCs80whuTrxVd9cQKOhsh5y2MFUFd0/YEh39o=",
-   "module": "sha256-ZkjBBn80Ypsy1sK5JjDviEypRQv0gonx+J2fEhRd8fI=",
-   "pom": "sha256-CdsOuO6vSgVRXFHqhEnsepNDA8RClx+vBaKjv+Pdcg8="
-  },
-  "io/ktor#ktor-serialization-kotlinx-jvm/3.0.2": {
-   "jar": "sha256-7ev2gsa0T1wEGMdTZiBY/EnYtCiDQwwUVTMl5dYl9eA=",
-   "module": "sha256-xWXcrUtBKuGDk9397AnVDkGMLBrjkiXfmjE6PNMzHqE=",
-   "pom": "sha256-dJJ1NviSnn2SYM6H5tQYHqiHO21VTg0elrRXaci+Jzs="
-  },
-  "io/ktor#ktor-serialization-kotlinx/3.0.2": {
-   "jar": "sha256-TzKD2f8tDDd6OBsREl1uwn4A/+l3nzkNRlgQ+p4muDI=",
-   "module": "sha256-+B50lIQb5WWuIG07YKZnPFN/ViFj1RQpkQBbWeZFStg=",
-   "pom": "sha256-p80Y3tZKwtjN4cqNnNfIzu3wL9SvAMXSpXkA7HAGdGQ="
-  },
-  "io/ktor#ktor-serialization/3.0.2": {
-   "jar": "sha256-pAMHIG3A87TjCKZU5NpDXhtlhqE14RP73VRTFNA2bWY=",
-   "module": "sha256-Z72k1YEflmRYblUUlqzcYTJ9eJ66ZsY3hQA0pUSMjpo=",
-   "pom": "sha256-Iw8L9xvwNOT+D4vQr0Qh1qUDbCYlp+43QFvoIzm0Jgw="
-  },
-  "io/ktor#ktor-sse-jvm/3.0.2": {
-   "jar": "sha256-XP0abi9o94ri3QBjHs1kWezaUAa4SXvpdG27jPNP0zk=",
-   "module": "sha256-TaRTVENT2tOnbMpgp6yUF4tyxXi9BZ30GK8d+g0bLPg=",
-   "pom": "sha256-y4ZtYBL5rOAQJ6WFWe+xSVyRKsPVvXOHOsivGswrOAU="
-  },
-  "io/ktor#ktor-sse/3.0.2": {
-   "jar": "sha256-EovE790rO8yQl0u4Yit1BGn7O57RnZVlIr/8/90JiLQ=",
-   "module": "sha256-ircREsIUUvKwbay+gO6gY/VAJio7+eUrc7aw5/E2dT0=",
-   "pom": "sha256-pYjxhVJAKEnDA8qEshrGybjlG0wcPqEnGSMHpvg+d2M="
-  },
-  "io/ktor#ktor-utils-jvm/3.0.2": {
-   "jar": "sha256-cwaoTtIvBj8u13WHwxiRuTKF8JfQjDecVW6g2EPb//8=",
-   "module": "sha256-MJWmuFPiKKfb8L84jcJ/IKkP4iah/57z8fpvZtuz1j8=",
-   "pom": "sha256-lfCMMbGhKTL3T1y3mJwDkydNHzk1ILJXv5cZ+C2XI/A="
-  },
-  "io/ktor#ktor-utils/3.0.2": {
-   "jar": "sha256-+roobS9H8fEkQhaFd8Lo2o/+AHX/dyzlgc0ADS9ptto=",
-   "module": "sha256-FvJ59eE7NVrIX9ySgb76GU0VcXVjPdGeE6RINy3ks5M=",
-   "pom": "sha256-jntaz7lKKXBp+Umzp2KGC8yBs/HiOJUHnZAh5+W68k0="
-  },
-  "io/ktor#ktor-websocket-serialization-jvm/3.0.2": {
-   "jar": "sha256-aXNC2WhFWsMd4vHFZ965BwGk9PT3+rVHGkpXIKUdPCQ=",
-   "module": "sha256-j4mo3ZGijxgHYSbvaMuTtcLfXii+y6mVawygpqX/pwY=",
-   "pom": "sha256-i5moCwf7E+4kBMGmBbN5NtHnL5EnTeCzvdKfzctYScY="
-  },
-  "io/ktor#ktor-websocket-serialization/3.0.2": {
-   "jar": "sha256-xpzFQ3bdJPOIQBRMJGTfQWyLJoYmhwoYUBtqXrQqD2o=",
-   "module": "sha256-qyyyxYWjd0iFDvZBpN5yK6oB1N7ESKD2aQ/Q/wbshPk=",
-   "pom": "sha256-TUPEMeL4b8W6ULta+lHsxeXWjjYB0zmapzsSDEaMYxE="
-  },
-  "io/ktor#ktor-websockets-jvm/3.0.2": {
-   "jar": "sha256-bsdftoQdf2byvZBJXStvm7Vv5nAkFLn/D1aP4hlGt1g=",
-   "module": "sha256-iRPBc41/jRvKo21t8fMIU/ZVnkAhQXDvAL5nyj2Ledk=",
-   "pom": "sha256-oZxfS31lfjDvbEsFOAkhMIMpQSV3XxsTLlXcAnSjkkQ="
-  },
-  "io/ktor#ktor-websockets/3.0.2": {
-   "jar": "sha256-L0eHngczu7drw88P0zLRLXlumabVNqRT2oIAYsW3Fhw=",
-   "module": "sha256-DcUFQli1THa9GXeGimgBdRdQLTtBema6bSlKotGSzfw=",
-   "pom": "sha256-yW3TFLMH+shA8TJso0VclCAtNHhqvb1xPZUBAXjx4LE="
+  "io/ktor#ktor-serialization-jvm/3.0.3": {
+   "jar": "sha256-eOsgTktY+TV81/XHqS0wFRhIjHIb7+22w4MtxMMqA1Q=",
+   "module": "sha256-/QBBxiRStmOzKZA4TZBkWEXHu72N8d/NUtQzDDyNBII=",
+   "pom": "sha256-L3hCaHUSjqN/PO03owpHhwxgQ065Ifvco5DxoXHRNAs="
+  },
+  "io/ktor#ktor-serialization-kotlinx-jvm/3.0.3": {
+   "jar": "sha256-EB+pOpuwobcNQQg0u60+egYKXrjaC6dvPG8Ac3reKOo=",
+   "module": "sha256-brj7UBN/2ybWXxEHLnnMNY+Mhghh7cZ7ehUmJaJHdCI=",
+   "pom": "sha256-re+2TEshFGtgUXi39wsiFsKlevaAHfYLw1btwVldgm4="
+  },
+  "io/ktor#ktor-serialization-kotlinx/3.0.3": {
+   "jar": "sha256-d+tmgYc8Fv/Gd5OVY3Qw+jldzIphexA3aRXYzgD6QmI=",
+   "module": "sha256-7ceDs6ZgpkliVP5DkM2cyYzYZ/rin3zj7qME6+ggWYk=",
+   "pom": "sha256-+LhknmxsFP1A3FRXQ5RFVYqkLGPXXf9qDR9wg8M/S/A="
+  },
+  "io/ktor#ktor-serialization/3.0.3": {
+   "jar": "sha256-hbl5HFFOpCYvCJ7tuUpE5gsftThNXTmGe1graLzsOyY=",
+   "module": "sha256-zNWcxlrfzXolXF7GnTht+PlrCMN/EYA2rgRS5sxHYJE=",
+   "pom": "sha256-aXBtaEGsAqiUDblGREJSlxFRhEn/QI5fswPnA7jmMEQ="
+  },
+  "io/ktor#ktor-sse-jvm/3.0.3": {
+   "jar": "sha256-X7/Cgzc4vCg9W7hGS/9I4I57UmAU4O/1go76nmm//fM=",
+   "module": "sha256-+mOIQpHIYZJF2avYNOF90DoXhfgVcJWEv5tpp4HWfJg=",
+   "pom": "sha256-Myqry2VHgNg+av6BCr133TFLIiD/JD/oqSnpM13g5Nw="
+  },
+  "io/ktor#ktor-sse/3.0.3": {
+   "jar": "sha256-7UrTKpWceOcN/fiDCXe489m8Cuub94+umWWLmFk9YqM=",
+   "module": "sha256-PMJac3BDqqM8hGZOEvxnLuOtMqR7yEXb3ah+HK35Zuk=",
+   "pom": "sha256-Fi+u9BKf0iyy2xutw98lLUWPhQd/3+c8KfQNf/nKDfU="
+  },
+  "io/ktor#ktor-utils-jvm/3.0.3": {
+   "jar": "sha256-SUjsATtxQX//yuGH5Kp5Q/JOr5ByEKSsm/hTrycTG3I=",
+   "module": "sha256-pUPSg/HrmPaqG6UGdA70M4bSrhUglhRZDHcZ5EJRhLw=",
+   "pom": "sha256-+EoAVAjeC5x63M0Swmo37DD0S8ifmHw0vQAhDJahAuI="
+  },
+  "io/ktor#ktor-utils/3.0.3": {
+   "jar": "sha256-s/8OYxM9DE/GuIQplcuV+ylq+ruYCkLx/GqK5dDm2SI=",
+   "module": "sha256-OreK94PHMrIAxKy/ZpsAYPLPmASAedqRJ9ycdZEv7PQ=",
+   "pom": "sha256-lxYtdXQRaUWqtTuW0D4IIuXod/xrIqHfSeDqmTcB7Hc="
+  },
+  "io/ktor#ktor-websocket-serialization-jvm/3.0.3": {
+   "jar": "sha256-gM3P1ziUjhI3ROJFNKdS6Qs1OzSFpcSMivF6JGepbnY=",
+   "module": "sha256-JgMKXx6mhHZwPTb8FLNytaijylYJiJ7Wcp/oNtFhNew=",
+   "pom": "sha256-zw633JtkOewYf0fToZM2j7hXItxp7J8THa7uprqcyG0="
+  },
+  "io/ktor#ktor-websocket-serialization/3.0.3": {
+   "jar": "sha256-Tyc3rI8MQRsTZU0Gv6snnKNj+U8xfzXDSRE66cgmHmM=",
+   "module": "sha256-f3JJr4JRNr/obL3xhgLxOPo48O2dMzgyRrvgfBi9KBQ=",
+   "pom": "sha256-YO0NZykauR5ZJ7e9mD9JZ2KzGlmVdWdRjYoHyI2syic="
+  },
+  "io/ktor#ktor-websockets-jvm/3.0.3": {
+   "jar": "sha256-TssI0z3A18nWuUOys+cG89Vfq+9YSwxy+y8MW6ig63o=",
+   "module": "sha256-GA/D4l3iTChPv0G6Dzs97Vbo83mV9M50pdIviZw/yYg=",
+   "pom": "sha256-QnP9T07krB1l8+i8irj2fgiMkr6P7sf5TVGXMzyDyhk="
+  },
+  "io/ktor#ktor-websockets/3.0.3": {
+   "jar": "sha256-D1GFDwNsX2noVgIl29G+fmsEI1RdUhUH65K5SsB9Nak=",
+   "module": "sha256-hqDKckpORnFUK5NH3PfR1V1bkt/ou6rG1aCvgCiVLac=",
+   "pom": "sha256-M70CqHGUfJU4yn6CZe6vbWm2Tnj37M5UXwGEtssE6Rg="
   },
   "io/netty#netty-buffer/4.1.93.Final": {
    "jar": "sha256-AHx9nDeN8C05BWfQ1931Qv/dsCG3MT2/UCOSET/6uwg=",
@@ -3319,9 +3319,12 @@
    "module": "sha256-mO+84WKQhF+zCN6UK5GjA4ZYuhUzoNL3eIO5bsqRQAI=",
    "pom": "sha256-3IVbPjOh9u/AP72/DZlRG3Swh+lplfAEUfvyyJrgpHc="
   },
-  "org/jetbrains/kotlinx#kotlinx-coroutines-android/1.9.0": {
-   "module": "sha256-ffHgTXfwzEEYkNmZqUSbDjvNTxWaRsMGCxECBMpgfUM=",
-   "pom": "sha256-voYCDNW5O4poykMYWgSbmwuqNF/Rvh/aoBT9rvktbnw="
+  "org/jetbrains/kotlinx#kotlinx-coroutines-android/1.10.0": {
+   "module": "sha256-yjbN/LU7sgDoM6cMuMoI9YdkdQrn4AipiJRbns1dk54=",
+   "pom": "sha256-K4OvqqmvJNoiSTdIgIaKO0s942JU+P3y5HEtKwexUHA="
+  },
+  "org/jetbrains/kotlinx#kotlinx-coroutines-bom/1.10.0": {
+   "pom": "sha256-dbMLAYZs+ZkcJGKMo7cpxDffNQbNECmW9ZG4MYxBAS8="
   },
   "org/jetbrains/kotlinx#kotlinx-coroutines-bom/1.6.4": {
    "pom": "sha256-qyYUhV+6ZqqKQlFNvj1aiEMV/+HtY/WTLnEKgAYkXOE="
@@ -3329,34 +3332,38 @@
   "org/jetbrains/kotlinx#kotlinx-coroutines-bom/1.9.0": {
    "pom": "sha256-vqVRHpAB8sWTq1CA3xMbIZq14ghcxZec5YPqzUlG/Xg="
   },
+  "org/jetbrains/kotlinx#kotlinx-coroutines-core-jvm/1.10.0": {
+   "jar": "sha256-dfY6CZPfpiah7GVAQvffwDjrB0Wp2d0Xhjvc+fIsQpo=",
+   "module": "sha256-AlPMU9U11TqEYy8swiPJwc2PmrVh3G5mzZqoYYP4roQ=",
+   "pom": "sha256-5805hUsie4kbV3cnIhuFJI9lkmO6VbtjBSYGT4ny9Go="
+  },
   "org/jetbrains/kotlinx#kotlinx-coroutines-core-jvm/1.6.4": {
    "jar": "sha256-wkyLsnuzIMSpOHFQGn5eDGFgdjiQexl672dVE9TIIL4=",
    "module": "sha256-DZTIpBSD58Jwfr1pPhsTV6hBUpmM6FVQ67xUykMho6c=",
    "pom": "sha256-Cdlg+FkikDwuUuEmsX6fpQILQlxGnsYZRLPAGDVUciQ="
   },
-  "org/jetbrains/kotlinx#kotlinx-coroutines-core-jvm/1.9.0": {
-   "jar": "sha256-rYnCiSI15nDyItgZyz2BGIFDyxmgW1nfmImuQmn1xwo=",
-   "module": "sha256-syGomeQNPONFcHqiz9qZg60NzGn+p0qbi/kGoWwc+Kk=",
-   "pom": "sha256-GcSImUGzqgmL1XzGTwL5razGVNVxoSqVbeS1uxSMZJk="
+  "org/jetbrains/kotlinx#kotlinx-coroutines-core/1.10.0": {
+   "jar": "sha256-TDSRGwGtPQNl4E0PH5891AHOdxM/KZyHhqNQ1wavKho=",
+   "module": "sha256-qyXrKTzuCr8c2NTpGRVJHKCOSPnwAhuS3Su0RgkyQeg=",
+   "pom": "sha256-zitzh9AwauefT2VSNlECa1qf5irNzR7+9bpcwF34BCQ="
   },
-  "org/jetbrains/kotlinx#kotlinx-coroutines-core/1.9.0": {
-   "jar": "sha256-cInDPBRYZQIHYNPbyl5GNBM8w91/65Jugw9t5u3iisY=",
-   "module": "sha256-rVNANKlTtOEsvuuHTGat+LHKFN8V/g0uZUeqNOht/so=",
-   "pom": "sha256-dw8nk9BeKwJ7nHmZOOwdLU7xQc5YGceAwyw5lcrbCkc="
+  "org/jetbrains/kotlinx#kotlinx-coroutines-play-services/1.10.0": {
+   "module": "sha256-p1rr0Z0ZNpCPWp3zVTYnc9NvMWIZ+ZP5eTslv4aQQAQ=",
+   "pom": "sha256-q6TFhwsQh9whJeLqmj5XC33JEL+JNu+FIXTWGGY8OOo="
   },
-  "org/jetbrains/kotlinx#kotlinx-coroutines-play-services/1.9.0": {
-   "module": "sha256-k9zumoMaL53NqVKLqyjXJOFeigv+xBlO+B1Ox+cwH/I=",
-   "pom": "sha256-BMklOqqrM6EDRGL//unXOkNiKpSBh/gDSLpcuXqydLE="
+  "org/jetbrains/kotlinx#kotlinx-coroutines-slf4j/1.10.0": {
+   "jar": "sha256-oJ5/gJV2VPK/j7i6J2fw862HkbHY4ckqyRw15ch2dwo=",
+   "module": "sha256-baJlmOzQL4emWGYq5lzaLbisZ0ydhxyd53bOFC5Ata4=",
+   "pom": "sha256-pg/d3T7mExBLMYe2WvGZDQAx8QIZ/j0EaAH2LN6rrIs="
   },
   "org/jetbrains/kotlinx#kotlinx-coroutines-slf4j/1.9.0": {
-   "jar": "sha256-hCh6m9dNy+ad6MFwGQsVWhHrtJqJ6U4DaslPx4MecyU=",
    "module": "sha256-ki7Xf8+ELN0KiwAi3bcPQdynPhc/WU5r/VkrTQONY64=",
    "pom": "sha256-LSRGR7/SJOKyCV/J6RqLGoUCwIpbaU0O1tCHdNmVsLE="
   },
-  "org/jetbrains/kotlinx#kotlinx-coroutines-swing/1.9.0": {
-   "jar": "sha256-zlBtgvNkJlGjn8cG89KSjYRncqZMkudJ8BjX8PIWgm8=",
-   "module": "sha256-awTD1eexpL/igT/DA5OTxP5d2n8D111wPKI++3neecc=",
-   "pom": "sha256-wRf4LkrMgiuoBZtKB7svNTauc5afMybTOdinYEtnZLI="
+  "org/jetbrains/kotlinx#kotlinx-coroutines-swing/1.10.0": {
+   "jar": "sha256-vXRYfM5sXTpC5ttkzW0dXz6z2HbpP/UlQa1lD3/yeTc=",
+   "module": "sha256-HTHnHSkD3Q/GR18R9lfhMtflG4g44EN8U+nLtKjbzkk=",
+   "pom": "sha256-z3wzqf2jEfhmKRFYMRzhW/lRnswpbRHBaPfrrep2S3k="
   },
   "org/jetbrains/kotlinx#kotlinx-datetime-jvm/0.6.1": {
    "jar": "sha256-vJSw/LRGR0LwLPVKPo2557FBoaBSyo3a9mKmCv+iFTA=",
diff --git a/pkgs/by-name/ke/keyguard/package.nix b/pkgs/by-name/ke/keyguard/package.nix
index d209f291eb8b..477dc9e3fff1 100644
--- a/pkgs/by-name/ke/keyguard/package.nix
+++ b/pkgs/by-name/ke/keyguard/package.nix
@@ -19,20 +19,20 @@
   makeDesktopItem,
   copyDesktopItems,
 }:
-stdenv.mkDerivation (finalAttrs: rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "keyguard";
-  version = "1.7.0";
+  version = "1.7.1";
 
   src = fetchFromGitHub {
     owner = "AChep";
     repo = "keyguard-app";
-    tag = "r20241212.2";
-    hash = "sha256-3i2+zs75Fq3wV894AkWyhj0uSw8BDDBjU/Y0+IBpnNE=";
+    tag = "r20241221";
+    hash = "sha256-AeomyFazONZatbxT6qaTt+/5eBAkgWYwti62CD98jkg=";
   };
 
   gradleBuildTask = ":desktopApp:createDistributable";
 
-  gradleUpdateTask = gradleBuildTask;
+  gradleUpdateTask = finalAttrs.gradleBuildTask;
 
   desktopItems = [
     (makeDesktopItem {
@@ -62,8 +62,6 @@ stdenv.mkDerivation (finalAttrs: rec {
 
   doCheck = false;
 
-  __darwinAllowLocalNetworking = true;
-
   gradleFlags = [ "-Dorg.gradle.java.home=${jdk17}" ];
 
   env.JAVA_HOME = jdk17;
